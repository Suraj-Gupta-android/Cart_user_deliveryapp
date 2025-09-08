import 'package:delivery_boy/features/orders/view/local/order_map.dart';
import 'package:delivery_boy/main.export.dart';
import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderInfoHead extends StatelessWidget {
  const OrderInfoHead({
    super.key,
    required this.order,
  });
  final ProductOrder order;


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: Corners.lgBorder,
        color: context.colorTheme.surface,
      ),
      padding: Insets.padAllContainer,
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: const Color(0x80FFE6BC),
                child: Assets.icon.orderBox.svg(),
              ),
              const Gap(Insets.med),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SelectableText(
                    '#${order.orderId}',
                    style: context.textTheme.bodyLarge,
                  ),
                  Text(
                    order.humanReadableTime,
                    style: context.textTheme.bodyMedium!.copyWith(
                      color: context.colorTheme.surfaceBright.withOpacity(.7),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Gap(Insets.med),
          OrderMap(
            destination: order.billingAddress?.latLng,
            address: order.billingAddress?.address,
          ),
          const Gap(Insets.med),
          Row(
            children: [
              Text(
                TR.of(context).address,
                style: context.textTheme.titleLarge,
              ),
              const Spacer(),
              TextButton.icon(
                style: TextButton.styleFrom(
                  backgroundColor:
                  context.colorTheme.primary.withOpacity(.1),
                ),
                onPressed: (){
                  openDirections(
                    order.billingAddress!.latLng!.latitude,
                    order.billingAddress!.latLng!.longitude,
                  );
                },
                icon: const Icon(Icons.map_outlined),
                label: Text(TR.of(context).goToMapLocation),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> openDirections(double endLat, double endLng) async {
    final location = await currentLocation();

    final Uri url = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&origin=${location.latitude},${location.longitude}&destination=$endLat,$endLng&travelmode=driving',
    );

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<LocationData> currentLocation() async {
    final locationService = Location();
    return await locationService.getLocation();
  }

}
