Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929363;
	b=lAkSCgrIbvwvvBp4gtoG51mXLhkjYUj2N6biMNWWd1nrL6Rz4WNmOvu92UECqKG3TYkY
	 tIOw7SHP9gD5gXOFCB+y52yRbVxt7mraoE+Utzs7OIpv8mGltYOEHKwJVPnZs0w/o3qgs
	 OC4R2uS99AFtmWR0gr+qCu0dVldIZBYhIuAHe1QkSlZQLxuWjPYvwGCaC+hHKop83IdVn
	 xaaKxsP56IpkYhVG624OswPEEMuHEozmwGNIUGIzZ7X0fz2qCj6SujrRc+5N0TBjs64Hu
	 XtZr9GuvRL7XzA3alqCdP0R0EyCjpu6alENr204TCjMacRvF2cK3JFFHnp5YBPujc4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/eFzPg0eS5u+rSLmDunM+YhgjSAl0mO0hmRg0ShIuyg=;
	b=ueRoZSTIpixJsg6zA3GTJfFdWATZBB31d0qsWyzHmGJLy5Gm4rMHNgtKDAL0DLWqYo9Y
	 pdUmN3TZrUyApY/M8368IlMtrtWh+MEG7+gbib96vXmEVHaw4dGR9Vr6VXLU+D1pvoSyQ
	 EvLDhayytISBd8+PCM9HFvaRE9hRET/j01ORwtG4UAt5aLIQHlI2AmMmqBjqA5KOJQZtL
	 hypvuiTnpaCMJLlaGDeVcboKpfk403EQ/8Nvh3/xLaD7izJkwWUza/LjCkVof3T7keOQx
	 x0il9OgNSOGLY1GsIutg8lHKK/2J1EEVo6OzhftpoI6YdAT/M9pURUFGdCykSbeCjVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUKp+oNH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD3A606A31D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUKp+oNH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CD311F0092B;
	Thu, 10 Dec 2026 19:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929363;
	bh=/eFzPg0eS5u+rSLmDunM+YhgjSAl0mO0hmRg0ShIuyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WUKp+oNHrHSTs8gb2IqVmmLEyzW6RG4BrtKC6C+rT2O1+wgs8vmf2SiOdXNPz0gA9
	 PJzi8priW97PWcKRjrZZ/f31dY4ykHboADFcxe24+TdIPu/wRm1l9DGTYYnr3OUY5g
	 ErG+a1U7LBbSn4b8vlvY2tQp/s7QRub7uHAxzfrM1WOEEhfioEFcBtgrL7Xw7IS4Nb
	 /GVN/DqHQHFnHhUQyQpIB4ezQni6K4IEnvp4Ltfrtae8ezQ1t4hq49k11Yi3liDbay
	 i+ivqH+e6IB1z2S2du6mLCOl6OUE5KFen9zxCrVf1oBLyi+qi5szQdckuKZXkA11iN
	 wXb+790vS8cuQ==
Message-ID: <sashiko-outbox-261885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/15] HID: haptic: Handle list reports separately
 and make auto trigger optional
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rong Zhang" <i@rong.moe>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-hid-haptic-kmod-v8-10-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
 <20261211-hid-haptic-kmod-v8-10-5cdd4ade6c42@rong.moe>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:02:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: haptic: __hid_haptic_feature_mapping() reads unfetched
  vendor ID/page
--

commit 684939bf9bdda0ae7e9cc1592f6a139463a3fc2d
Author: Rong Zhang <i@rong.moe>

HID: haptic: Handle list reports separately and make auto trigger optional

This commit tracks the Waveform List and Duration List feature reports
independently from the Auto Trigger report so Auto Trigger becomes
optional, and moves Waveform Vendor ID and Vendor Page parsing into
__hid_haptic_feature_mapping().

Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-g=
uidelines/input-haptics-implementation-guide
Link: https://usb.org/sites/default/files/hutrr63b_-_haptics_page_redline_0=
.pdf

> diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
> index 885c4e690baaa..45034a38a6c5f 100644
> --- a/drivers/hid/hid-haptic.c
> +++ b/drivers/hid/hid-haptic.c
> @@ -15,38 +15,72 @@
> =20
>  #include "hid-haptic.h"
> =20
> +static bool hid_haptic_report_seen(struct hid_haptic_device *haptic, str=
uct hid_report *report)
> +{
> +	/*
> +	 * The collections/usages may share a report, so fetch each unique
> +	 * report only once.
> +	 */
> +	return report =3D=3D haptic->waveform_list_report ||
> +	       report =3D=3D haptic->duration_list_report ||
> +	       report =3D=3D haptic->auto_trigger_report;
> +}
> +
> +static void hid_haptic_get_report(struct hid_device *hdev, struct hid_ha=
ptic_device *haptic,
> +				  struct hid_report *report)
> +{
> +	if (hid_haptic_report_seen(haptic, report))
> +		return;
> +
> +	hid_device_io_start(hdev);
> +	hid_hw_request(hdev, report, HID_REQ_GET_REPORT);
> +	hid_hw_wait(hdev);
> +	hid_device_io_stop(hdev);
> +}
> +
>  static void __hid_haptic_feature_mapping(struct hid_device *hdev, struct=
 hid_haptic_device *haptic,
>  					 struct hid_field *field, struct hid_usage *usage)
>  {
>  	u16 usage_hid;
> =20
> -	if (usage->hid =3D=3D HID_HP_AUTOTRIGGER) {
> +	switch (usage->hid) {
> +	case HID_HP_AUTOTRIGGER:
>  		if (usage->usage_index >=3D field->report_count) {
>  			hid_err(hdev, "HID_HP_AUTOTRIGGER out of range\n");
>  			return;
>  		}
> =20
> -		hid_device_io_start(hdev);
> -		hid_hw_request(hdev, field->report, HID_REQ_GET_REPORT);
> -		hid_hw_wait(hdev);
> -		hid_device_io_stop(hdev);
> -		haptic->default_auto_trigger =3D
> -			field->value[usage->usage_index];
> +		hid_haptic_get_report(hdev, haptic, field->report);
>  		haptic->auto_trigger_report =3D field->report;
> -	} else if ((usage->hid & HID_USAGE_PAGE) =3D=3D HID_UP_ORDINAL) {
> +		haptic->default_auto_trigger =3D field->value[usage->usage_index];
> +		break;
> +	case HID_HP_WAVEFORMVENDORID:
> +		haptic->vendor_id =3D field->value[usage->usage_index];
> +		break;
> +	case HID_HP_WAVEFORMVENDORPAGE:
> +		haptic->vendor_page =3D field->value[usage->usage_index];
> +		break;

[Severity: Medium]
Can haptic->vendor_id and haptic->vendor_page be read before field->report
has been fetched?

report_features() walks usages in descriptor order before any
HID_REQ_GET_REPORT runs, so if HID_HP_WAVEFORMVENDORID or
HID_HP_WAVEFORMVENDORPAGE precedes the other haptic usages in a shared
report, field->value[] is still 0.

hid_haptic_upload_effect() then rejects valid vendor-range waveforms with
-EINVAL.  If these cases call hid_haptic_get_report(),
hid_haptic_report_seen() will also need to track the report to avoid
redundant transfers when usages share a report.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-hid-haptic=
-kmod-v8-0-5cdd4ade6c42@rong.moe?part=3D10
