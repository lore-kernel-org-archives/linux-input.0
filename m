Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297140;
	b=fQ548KcZHy4vWDJ4gutLtf4zuxjsdFjedEXPv1qdIVwAruqpfKJDo8DYoBGn7sPvjlPe
	 Yz7uou0QLiHxNwjRtt1QZX04PhZdlh8mMi9XovVOONqdPzicNQfaoBH1zHSiA2Q4XIiVp
	 uQPbPGc4IDZBvaF2V4V9yNe2Ig3bmiSM6sAuAjWoUyzWEvMdn7MJZdzd8oszU1aZGcYSR
	 lB83vKma+6AAbo2PbBDVxOuCLAkvggr/MUfH96I1ykr0hILdikxcDgtGr+3YHZ/FhchBF
	 N+fjQs7TL87E2gxbcUhdUnRkP+K2z34cU5hzwhftgn90pint/8hBpV4tFuE4Ih9nwXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297140;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=mDOsj8g7ZMYf0Z4DLV+7IMRxtXmIS/H2ZF8vchljqe4=;
	b=BZGADd7HO0VbVazT6vkzsm1jipvv4AdM4AkH8Q4elYXrjC+4kzszxELXvtZNrZ+awSaA
	 1/vBew9A2rTYCIEVR9NZnJEe8TZbJrBiBOSGis1UvyYfOYhUZWPv4usewFnKU6SsD7cBq
	 gYLMX+LaHOSjAfxYl9OsV324vHVoCP/GMcVokqWFe0u/UAP8ziHbZNlyqfl8XVVxw8LaT
	 ZTEfZKiCaWLxchQ1ARu4gVJOzBdjdpV4cvbeSWeELqT29CwTUYpP0NpWTll/4p0EOgRmk
	 HgxV4z0AgiJvvN3J7lwOAD5U9U2XetmCwN8tm1OcUHjoobEmvIYb27X0jpbSw/y9xfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QknvBkCG;
	arc=none smtp.remote-ip=91.218.175.170
Received: from out-170.mta0.migadu.com (out-170.mta0.migadu.com [91.218.175.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC8E606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 14:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QknvBkCG
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mDOsj8g7ZMYf0Z4DLV+7IMRxtXmIS/H2ZF8vchljqe4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798297136; v=1; x=1798901936;
 b=QknvBkCGogwRdtLF/JsQ3lConMff+LrRCKMSigezh+e407qHAhIrLHOZQM97EC9nCUNSR0s5
 03ixQC0PSsN2szjcD9ZfzB7XEWvlOFagN8gXecbQCcKnKhXYCzuHTPPDFJgPHR8o0dsVh59ulrB
 +K27RQwVlxHyXbhoMe/gWsYA=
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c20eb264db1038e2;
	Sat, 26 Dec 2026 14:58:56 +0000
X-Mizu-Trace-ID: c20eb264db1038e2
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 15:58:49 +0100
From: Denis Benato <denis.benato@linux.dev>
To: Steven Feng <steven@joint-cloud.com>
Cc: jikos@kernel.org, bentiss@kernel.org, linux-input@vger.kernel.org
Message-ID: <bbb8ce20-8e59-42d8-9ebd-00d8c684ea1d@linux.dev>
In-Reply-To: <tencent_1C65EFF654F87089E102620F0A2F15952C08@qq.com>
References: <tencent_1C65EFF654F87089E102620F0A2F15952C08@qq.com>
Subject: Re: [PATCH] HID: asus: Support single-zone I2C LampArray keyboard
 backlights
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Correlation-ID: <bbb8ce20-8e59-42d8-9ebd-00d8c684ea1d@linux.dev>

25 dic 2026 17:46:29 Steven Feng <steven@joint-cloud.com>:

> On the ASUS TX Gaming FA608FM, changing asus::kbd_backlight updates
> the reported brightness but leaves the keyboard dark. The I2C
> controller (0b05:19b6) is already bound to hid-asus, yet it lacks
> the ASUS vendor input page and report 0x5a needed to register the
> brightness listener. Direct HID LampArray updates light the keyboard.
>

Hi,

Thanks for looking into this.

> Keep the vendor path first. For I2C devices already marked for
> keyboard backlight support, discover the numbered feature reports
> by their LampArray application, logical usages and payload sizes.
> Do not send vendor handshakes to those feature reports if their IDs
> overlap the vendor IDs. Require a single lamp and keyboard array kind
> before taking control, without relying on board names or fixed IDs.
>

Why wouldn't you send the handshake? It doesn't harm sending it and simply =
setting the firmware lighting (auto on the lamparray protocol) is enough.

> Use the existing WMI listener and worker to set the white level of
> lamp zero. Replay brightness on I2C reset-resume and restore autonomous
> mode on removal or a failed range update.
>

ASUS as well as many other vendors are using LampArray, whit it it comes th=
e necessity to have a much more structured approach than this.

Accepting this solves an immediate problems but leaves a hugely more bigger=
 problem to the table, moreover I am not liking this mixing of sysfs interf=
ace to control unrelated protocols.

We have planned a much more robust control interface for asus and lamparray=
, so I kindly ask you to either wait or take part into it, but be aware tha=
t the endeavour is really big and will take a lot of skills, testing and ti=
me.

> Built and booted Linux 7.4.0-asus on the FA608FM (x86-64). The
> hid-asus driver bound to the I2C controller (0b05:19b6). Mock I/O
> tests used the FA608FM descriptor and attributes, remapped report
> IDs and negative cases.
>
> Fixes: 9dc6fdaaa730 ("HID: asus: add i2c entry for FA808UM and other TUFs=
")


This is not a fix: that commit did exactly what I needed it to do: nothing =
more and thing less.

> Link: https://github.com/OpenGamingCollective/asusctl/issues/284
> Signed-off-by: Steven Feng <steven@joint-cloud.com>
> ---
> drivers/hid/hid-asus.c | 155 +++++++++++++++++++++++++++++++++++++++--
> 1 file changed, 148 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 4f5749c9b2dbba74122fcc1c5aea9583602197a2..4514f2781b7316ea6079e7ea8=
6b178f42f9648e1 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c
> @@ -51,6 +51,13 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
> #define FEATURE_KBD_LED_REPORT_ID1 0x5d
> #define FEATURE_KBD_LED_REPORT_ID2 0x5e
>
> +#define ASUS_LAMP_ARRAY_USAGE=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x00590001
> +#define ASUS_LAMP_ARRAY_ATTRIBUTES 0x00590002
> +#define ASUS_LAMP_ARRAY_KIND_KEYBOARD=C2=A0 1
> +#define ASUS_LAMP_RANGE_UPDATE=C2=A0=C2=A0=C2=A0=C2=A0 0x00590060
> +#define ASUS_LAMP_ARRAY_CONTROL=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 0x00590070
> +#define ASUS_LAMP_UPDATE_COMPLETE=C2=A0 BIT(0)
> +
> #define ROG_XGM_REPORT_SIZE 300
>
> #define ROG_ALLY_REPORT_SIZE 64
> @@ -176,6 +183,8 @@ struct asus_drvdata {
> =C2=A0=C2=A0=C2=A0 bool battery_in_query;
> =C2=A0=C2=A0=C2=A0 unsigned long battery_next_query;
> =C2=A0=C2=A0=C2=A0 struct asus_hid_listener listener;
> +=C2=A0=C2=A0 u8 lamp_array_control_id;
> +=C2=A0=C2=A0 u8 lamp_range_update_id;
> =C2=A0=C2=A0=C2=A0 bool fn_lock;
> =C2=A0=C2=A0=C2=A0 struct asus_xgm_led *xgm_led;
> };
> @@ -706,14 +715,54 @@ static void asus_kbd_set_fn_lock(struct hid_device =
*hdev, bool enabled)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hid_err(hdev, "Asus failed to =
set fn lock: %d\n", ret);
> }
>
> +static int asus_lamp_array_control(struct hid_device *hdev, bool autonom=
ous)
> +{
> +=C2=A0=C2=A0 struct asus_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +=C2=A0=C2=A0 const u8 buf[] =3D { drvdata->lamp_array_control_id, autono=
mous };
> +=C2=A0=C2=A0 int ret;
> +
> +=C2=A0=C2=A0 ret =3D asus_kbd_set_report(hdev, buf, sizeof(buf));
> +=C2=A0=C2=A0 if (ret < 0)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return ret;
> +
> +=C2=A0=C2=A0 return ret =3D=3D sizeof(buf) ? 0 : -EIO;
> +}
> +
> +static int asus_lamp_array_set_brightness(struct hid_device *hdev, u8 br=
ightness)
> +{
> +=C2=A0=C2=A0 struct asus_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +=C2=A0=C2=A0 u8 value =3D brightness * U8_MAX / ASUS_EV_MAX_BRIGHTNESS;
> +=C2=A0=C2=A0 const u8 buf[] =3D {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 drvdata->lamp_range_update_id, ASUS=
_LAMP_UPDATE_COMPLETE,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0, 0, 0, 0, /* First and last lamp =
ID, both zero */
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 value, value, value, U8_MAX,
> +=C2=A0=C2=A0 };
> +=C2=A0=C2=A0 int ret;
> +
> +=C2=A0=C2=A0 ret =3D asus_lamp_array_control(hdev, false);
> +=C2=A0=C2=A0 if (ret)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return ret;
> +
> +=C2=A0=C2=A0 ret =3D asus_kbd_set_report(hdev, buf, sizeof(buf));
> +=C2=A0=C2=A0 if (ret =3D=3D sizeof(buf))
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return 0;
> +
> +=C2=A0=C2=A0 asus_lamp_array_control(hdev, true);
> +=C2=A0=C2=A0 return ret < 0 ? ret : -EIO;
> +}
> +
> static void asus_kbd_set_brightness(struct hid_device *hdev, u8 brightnes=
s)
> {
> +=C2=A0=C2=A0 struct asus_drvdata *drvdata =3D hid_get_drvdata(hdev);
> =C2=A0=C2=A0=C2=A0 const u8 buf[FEATURE_KBD_REPORT_SIZE] =3D {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 FEATURE_KBD_REPORT_ID, 0xba, 0=
xc5, 0xc4, brightness
> =C2=A0=C2=A0=C2=A0 };
> =C2=A0=C2=A0=C2=A0 int ret;
>
> -=C2=A0=C2=A0 ret =3D asus_kbd_set_report(hdev, buf, sizeof(buf));
> +=C2=A0=C2=A0 if (drvdata->lamp_array_control_id)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D asus_lamp_array_set_brightn=
ess(hdev, brightness);
> +=C2=A0=C2=A0 else
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D asus_kbd_set_report(hdev, b=
uf, sizeof(buf));
> =C2=A0=C2=A0=C2=A0 if (ret < 0)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hid_err(hdev, "Asus failed to =
set keyboard backlight: %d\n", ret);
> }
> @@ -979,7 +1028,80 @@ static bool asus_has_report_id(struct hid_device *h=
dev, u16 report_id)
> =C2=A0=C2=A0=C2=A0 return false;
> }
>
> -static int asus_kbd_register_leds(struct hid_device *hdev)
> +/* Never send a vendor handshake to a LampArray feature report. */
> +static bool asus_has_vendor_report(struct hid_device *hdev, u8 id)
> +{
> +=C2=A0=C2=A0 struct hid_report *report =3D hdev->report_enum[HID_FEATURE=
_REPORT].report_id_hash[id];
> +
> +=C2=A0=C2=A0 if (hdev->bus =3D=3D BUS_I2C && report && report->applicati=
on =3D=3D ASUS_LAMP_ARRAY_USAGE)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return false;
> +
> +=C2=A0=C2=A0 return asus_has_report_id(hdev, id);
> +}
> +
> +/* Report IDs are assigned by firmware, so match the logical collections=
. */
> +static u8 asus_lamp_report_id(struct hid_device *hdev, u32 usage, u32 si=
ze)
> +{
> +=C2=A0=C2=A0 struct hid_report_enum *features =3D &hdev->report_enum[HID=
_FEATURE_REPORT];
> +=C2=A0=C2=A0 struct hid_report *report;
> +=C2=A0=C2=A0 u8 id =3D 0;
> +
> +=C2=A0=C2=A0 list_for_each_entry(report, &features->report_list, list) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (report->application !=3D ASUS_L=
AMP_ARRAY_USAGE ||
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 !report->ma=
xfield || report->field[0]->logical !=3D usage)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 continue;
> +
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Only accept an unambiguous, numb=
ered report of the expected size. */
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (id || !report->id || report->si=
ze !=3D (size - 1) * 8)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return 0;
> +
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 id =3D report->id;
> +=C2=A0=C2=A0 }
> +
> +=C2=A0=C2=A0 return id;
> +}
> +
> +struct asus_lamp_array_attributes {
> +=C2=A0=C2=A0 u8 id;
> +=C2=A0=C2=A0 __le16 lamp_count;
> +=C2=A0=C2=A0 __le32 bounding_box[3];
> +=C2=A0=C2=A0 __le32 kind;
> +=C2=A0=C2=A0 __le32 min_update_interval;
> +} __packed;
> +
> +static bool asus_kbd_init_lamp_array(struct hid_device *hdev)
> +{
> +=C2=A0=C2=A0 struct asus_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +=C2=A0=C2=A0 struct asus_lamp_array_attributes *attrs __free(kfree) =3D =
NULL;
> +=C2=A0=C2=A0 u8 attributes, control, update;
> +=C2=A0=C2=A0 int ret;
> +
> +=C2=A0=C2=A0 if (hdev->bus !=3D BUS_I2C)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return false;
> +
> +=C2=A0=C2=A0 attributes =3D asus_lamp_report_id(hdev, ASUS_LAMP_ARRAY_AT=
TRIBUTES, sizeof(*attrs));
> +=C2=A0=C2=A0 control =3D asus_lamp_report_id(hdev, ASUS_LAMP_ARRAY_CONTR=
OL, 2);
> +=C2=A0=C2=A0 update =3D asus_lamp_report_id(hdev, ASUS_LAMP_RANGE_UPDATE=
, 10);
> +=C2=A0=C2=A0 if (!attributes || !control || !update)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return false;
> +
> +=C2=A0=C2=A0 attrs =3D kzalloc_obj(*attrs);
> +=C2=A0=C2=A0 if (!attrs)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return false;
> +
> +=C2=A0=C2=A0 ret =3D hid_hw_raw_request(hdev, attributes, (u8 *)attrs, s=
izeof(*attrs),
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 HID_FEATURE_REPORT, HID_REQ_GET_REPORT);
> +=C2=A0=C2=A0 if (ret !=3D sizeof(*attrs) || attrs->id !=3D attributes ||
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 le16_to_cpu(attrs->lamp_count) !=3D=
 1 ||
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 le32_to_cpu(attrs->kind) !=3D ASUS_=
LAMP_ARRAY_KIND_KEYBOARD)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return false;
> +
> +=C2=A0=C2=A0 drvdata->lamp_array_control_id =3D control;
> +=C2=A0=C2=A0 drvdata->lamp_range_update_id =3D update;
> +=C2=A0=C2=A0 return true;
> +}
> +
> +static int asus_kbd_init_vendor_leds(struct hid_device *hdev)
> {
> =C2=A0=C2=A0=C2=A0 struct asus_drvdata *drvdata =3D hid_get_drvdata(hdev)=
;
> =C2=A0=C2=A0=C2=A0 struct usb_interface *intf;
> @@ -1009,6 +1131,22 @@ static int asus_kbd_register_leds(struct hid_devic=
e *hdev)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 le16_t=
o_cpu(udev->descriptor.idProduct));
> =C2=A0=C2=A0=C2=A0 }
>
> +=C2=A0=C2=A0 return 0;
> +}
> +
> +static int asus_kbd_register_leds(struct hid_device *hdev, bool is_vendo=
r)
> +{
> +=C2=A0=C2=A0 struct asus_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +=C2=A0=C2=A0 int ret;
> +
> +=C2=A0=C2=A0 if (is_vendor && asus_has_vendor_report(hdev, FEATURE_KBD_R=
EPORT_ID)) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =3D asus_kbd_init_vendor_leds(h=
dev);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (ret)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return ret;
> +=C2=A0=C2=A0 } else if (!asus_kbd_init_lamp_array(hdev)) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return 0;
> +=C2=A0=C2=A0 }
> +
> =C2=A0=C2=A0=C2=A0 drvdata->listener.brightness_set =3D asus_kbd_backligh=
t_set;
> =C2=A0=C2=A0=C2=A0 ret =3D asus_hid_register_listener(&drvdata->listener)=
;
> =C2=A0=C2=A0=C2=A0 if (ret < 0) {
> @@ -1435,7 +1573,7 @@ static void asus_initialize_reports(struct hid_devi=
ce *hdev)
> =C2=A0=C2=A0=C2=A0 int ret;
>
> =C2=A0=C2=A0=C2=A0 for (int r =3D 0; r < ARRAY_SIZE(asus_report_id_init);=
 r++) {
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (asus_has_report_id(hdev, asus_r=
eport_id_init[r])) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (asus_has_vendor_report(hdev, as=
us_report_id_init[r])) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ret =
=3D asus_kbd_init(hdev, asus_report_id_init[r]);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (re=
t < 0)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 hid_warn(hdev, "Failed to initialize 0x%x: %d.\n",
> @@ -1509,6 +1647,9 @@ static int __maybe_unused asus_reset_resume(struct =
hid_device *hdev)
> =C2=A0=C2=A0=C2=A0 if (!drvdata->tp)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 asus_initialize_reports(hdev);
>
> +=C2=A0=C2=A0 if (drvdata->lamp_array_control_id)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return asus_resume(hdev);
> +
> =C2=A0=C2=A0=C2=A0 if (drvdata->tp)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return asus_start_multitouch(h=
dev);
>
> @@ -1636,10 +1777,8 @@ static int asus_probe(struct hid_device *hdev, con=
st struct hid_device_id *id)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> =C2=A0=C2=A0=C2=A0 }
>
> -=C2=A0=C2=A0 /* Laptops keyboard backlight is always at 0x5a */
> -=C2=A0=C2=A0 if (is_vendor && (drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT=
) &&
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (asus_has_report_id(hdev, FEATURE_K=
BD_REPORT_ID)) &&
> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (asus_kbd_register_leds(hdev)))
> +=C2=A0=C2=A0 if ((drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT) &&
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 asus_kbd_register_leds(hdev, is_ven=
dor))
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 hid_warn(hdev, "Failed to init=
ialize backlight.\n");
>
> =C2=A0=C2=A0=C2=A0 /*
> @@ -1692,6 +1831,8 @@ static void asus_remove(struct hid_device *hdev)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 devm_led_classdev_unregister(&=
hdev->dev, &drvdata->xgm_led->cdev);
>
> =C2=A0=C2=A0=C2=A0 asus_worker_stop(drvdata->worker);
> +=C2=A0=C2=A0 if (drvdata->lamp_array_control_id && drvdata->listener.bri=
ghtness_set)
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 asus_lamp_array_control(hdev, true)=
;
> =C2=A0=C2=A0=C2=A0 hid_hw_stop(hdev);
> }
>
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88

