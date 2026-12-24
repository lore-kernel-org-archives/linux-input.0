Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798111780;
	b=hF1aeVThPXFW2FTenLVhF8Kdnd9jDwHfHNlUwLNyKb/WQRLJ5M7eHtViRSHvRApdy3qR
	 UlbryhZlErnNDug5FVrxHeJBuSERn4iWvdt5pqPBMOxn4Ir/YQJpI23J0k2UnRlnwcvsW
	 OkfPH456KFt2lJnw0niBQy8l37mTj00a76irr3obEVczxBnZIisEAQV2WPHqlHYZpp5SU
	 wPmmMvoWSfPSUq9Saq6rf48T9jdFFr7H7eQUOoQ7S9DPXbWt73sjeAMKOtVaOal9FjnTY
	 W+kSPI1u9mM1kz7e0tmORa91pciDvqWId4PYqbD7q1v7EnBHa6YV0N9nujm4Qn8J/vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NjIaBLR4v4D6GP9UYXFq1NrWKyOvTV9TNyELdsqPT9M=;
	b=WWqB1BLFCEjsUC+tS+/73w/MLVMP4wB+ie5I8uEKndVQqs6U3uEWwFEGvoaeGf/0G6o0
	 3aCxAQxCBVgjHQwiz3pxyXpCgV3NwMlaOSPN/sSR752EZPOZ+x77Fp6T86Q/GWD223IRZ
	 LrQ3xf/aL7npXIc4uXi5amgvLLGF3iSmEwKGm1/4sEkFNRFtfVcO0vBA/PcySzBtC/6Cs
	 sdAgowHYnCv/fO1tIq+EE4EEj+4qFe6snvZASa1b07FrRML6LWrvI6PyQslRPS/l/JyRK
	 wmJ0nEq6W5o26XzMMveCWRTgbNt/Uv1ApvtIMn2SexN3/xi3J65lsNdRiH1vYQRQtYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buJu1zNq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B931B606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 11:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B931B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buJu1zNq
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3beff02dd07so19715531fa.3
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 03:29:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798111778; cv=none;
        d=google.com; s=arc-20260327;
        b=Qj9baS5rxVqLQ9nhjv5SacwtotpHEXcYIcmn2J2X/tD69bTlF6mgxFJ/FEH0bhLlU7
         HVSt0RYCncW2AGP9RlZpI84hXcmsc6TqsMtwO3doMLkH/TsBqexc9u2OypwJherpWMay
         4uqDhRg6lPmC30Jm4D0jKwZ6zbQlKBNtHz6HLkMwgxUAxmZ/xvhq3VD9bOWODz17kVTk
         FMBH2wY/miFnmaHkqWgKs7H7z1spEgLD9Pt0RCfoq3WF0fCnx57xTwwNBjzafNfopOZv
         jbQbc6hfP+AKrW9K4VzF7WwuKtt+udsXzXT+gja1ZasmdgixSKRWh57iR2BbSKhblWck
         lc+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NjIaBLR4v4D6GP9UYXFq1NrWKyOvTV9TNyELdsqPT9M=;
        fh=FFe8+1RTm1x1iHsf6XReBywpwzoLVLP/XRnDQ9w0W4o=;
        b=qG7vy/g543jy8Bf8Mgg5CEP+jULK12TXK1aghi+/XTNunVEx9DoFB5BmBqcej0Wh6S
         W4dzIRdakqqMf+Vu56bVGa7rV7zPKUaROQ/7AkNY88vJq9xbLwjR05QX8FO5U84TgU3D
         H3mr540j7EtZ+SD/18OeU11XG9Bmf70j5xoBCbpbKuapuvN8FtGEALpkqvzAXxXg/3NA
         pHPLzzbUQmhKwm+m8moBmPd7lnOvr/bHsbqMtKIzhuHVpXZuWMqApVN0OG98k+906ycF
         MDUwtizrpNGZrdktkqG1dberj7sSMX32e8p6C2sL+OtGI5VrZY4rknO2D52d94saE1V9
         6IUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111778; x=1798716578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NjIaBLR4v4D6GP9UYXFq1NrWKyOvTV9TNyELdsqPT9M=;
        b=buJu1zNqU5Jzg2jeo2OZMS9svmHkqez8XibuI4AVUcgfDcKyDlgjVgXyUfX3wP47zK
         20TOZWT5cL2hcloz5IQ0st1UcFfhneAnqPjBDwXWFKu612/jV3rJenpqeN/oi3dLUc4c
         Uxs84tFhtnUNiYBg6NTU14v6UudOrf5zQSYzpZaZoyz1mM9y0FCXKTCVc6Wk+j+7GC4i
         hzLDLpmI+RhzZ9ILH+DQJ05FTwRBudfBifGAcLQq+JuXaL/0XHiHxdxrdLAtiUC2OA0H
         NclpEir3PMrk023GEzHySJWYRiPqfTW3phyyDyGpSQ7jhAysNvPuaj4JQNftkuZvom6N
         K96g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111778; x=1798716578;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjIaBLR4v4D6GP9UYXFq1NrWKyOvTV9TNyELdsqPT9M=;
        b=D460khSWKwhT1y+A+zBEQ60UW1P2l+eOMwhwNeHHFCg40OA06zEC+IvclyxkgpVQsT
         lARxWBaVlRXu6KkSNNWvV8epqgXH3uUhex4dHBRXenUDZY/dLuigLCiL0nTINzVouBLg
         W24KCbFYuVVBve7iovr5sH4OhQR4ALWD71gvGE95EfhkWvVtMZFzvV16+mzO67xRXrSF
         uQacg4ZyZ//n2rRPNcf8s9crkNqB8YzDZhvh1zuUeEHbT++/wVVSnxbRerc1+U79S8zB
         /yEl1GZcgbu439G4eulB2iNdo0kit/dhDrGpoGxeRiOB66gXKRNUQsZtBVOR/KD6uGYm
         kduQ==
X-Forwarded-Encrypted: i=1; AL+hErF8jRVn9YG4VkIeXTbjf/LjN83NTrFobeoNdtJcMqAe8RuCI9XLeSHxamT1uAsKEFHyIDnjHeXd2VQQ7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEA4fxvwpcCxVdg0wK+mxPsNlbkXEYnKivTDWW09wKPiOS/g2ZN
	cJfFFH2wt7tY/IfGQBrexlhmg4FlYGTwjgLcs+XIH5QjdLTTuLp1ksO4Ah72QvuGU9ZQPOOenMy
	QaWzaZ7BvPKT/pwbLV3Hag9sY81mPA9hpoE+v
X-Gm-Gg: AZFdTZfj0k2iGB6UFDuEgETFIiRikEjCa+SWvW5tC0HqKU7tOWxvSsODzQA2HYmQTOL
	h+Lf6x+x0zcS1MckDOWnpQYnQ/95kMKqVdx81nsESQXrHv79/Iudv6C9p4rf8GUfFxlDQqhUEY4
	U4Tvrua96WRKn3eybmCsdx+wOHzZxyo+0GUeW90Mn8FSVC0fHW0Q3VfJHqst1yszDOKfnMG0sF4
	kKAlPSOGGkA6oW+r1KIgN99H826JGkJfwKjhsjqNrhbbzdg1r891yEbpcQ3vLMeQdTZPOQGhlPb
	Wz9Wy0LYITYAm3V5OXo9c6fJamvcPxH9IyK+S0ktCZ66BvEvTIWjgEJ0Ef0ElKzAeATdP5LnWbd
	NMjVjkVA/NRp1rhxmxVlHA90pTOcpr73VWzLbwOrqYpRPUDAp74Ue2pXSRjqortHZ6EmAJd9D+A
	s9N1l6P36O2J6RWtYL
X-Received: by 2002:a05:651c:b08:b0:3be:c148:da6 with SMTP id
 38308e7fff4ca-3c253f37833mr22124231fa.15.1798111777535; Thu, 24 Dec 2026
 03:29:37 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223-pro-x3-v1-1-91a34d86822c@neys.be>
In-Reply-To: <20261223-pro-x3-v1-1-91a34d86822c@neys.be>
From: =?UTF-8?B?TcOpdmVu?= <meven29@gmail.com>
Date: Thu, 24 Dec 2026 12:29:26 +0100
X-Gm-Features: Aa3M54oDJXFvVgRfiRfbPOwmYCZl9fDsMmb6PGy3efgbT6Qxv3j_0r8BJiXl0o8
Message-ID: <CAOvFf8O6-C+vEfS1_nYF0be56+gA02PyAsHz40aEskco41DYnw@mail.gmail.com>
Subject: Re: [PATCH] HID: logitech-headset: add the PRO X3 LIGHTSPEED
To: michael@neys.be
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	=?UTF-8?Q?Filipe_La=C3=ADns?= <lains@riseup.net>, 
	=?UTF-8?Q?M=C3=A9ven_Car?= <meven@kde.org>, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michael,

Thanks for the patch and for the frame captures. A table per model is
what I had in mind for the next headset.

I added your patch to the out-of-tree DKMS module, so PRO X3 owners can
use it before it reaches a kernel release:
https://github.com/meven/hid-logitech-headset

Two of the automated review points look right to me for a v2:

- In logi_headset_raw_event(), compare the whole header, the report ID
  and the 0x23 address, for example with
  memcmp(data, model->request, 1 + model->offset). Otherwise a report
  0x50 frame for another device on the receiver is read as a headset
  frame.

- A device bound through the new_id sysfs file gets a driver_data of 0,
  so headset->model is NULL. Returning -ENODEV from probe when there is
  no model avoids the NULL dereference later.

The Kconfig help text can list the PRO X3 next to the PRO X 2 as well.

One more thing outside the kernel: the receiver's product string, "PRO
X3 LIGHTSPEED", has no "headset" in it, so udev gives its sound card no
headset form factor and UPower shows the battery as an audio device.
The PRO X 2 had the same problem, fixed in systemd's
hwdb.d/70-sound-card.hwdb. I am sending the same one-line entry for
046d:0b45 to systemd (https://github.com/systemd/systemd/pull/45600),
and the DKMS repo ships it until then.

Thanks,
Meven

Le mer. 23 d=C3=A9c. 2026 =C3=A0 20:36, Michael Neys via B4 Relay
<devnull+michael.neys.be@kernel.org> a =C3=A9crit :
>
> From: Michael Neys <michael@neys.be>
>
> The PRO X3 LIGHTSPEED receiver speaks the same vendor protocol as the
> PRO X 2, but on report 0x50 instead of 0x51. Report 0x50 carries the
> address of the headset in the second byte, so every field after it
> moves along by one byte. The battery feature also sits at index 5
> instead of 4 on this headset.
>
> Describe each model with its battery request, the size of the extra
> header and the battery feature index, and pass it in driver_data. The
> PRO X 2 keeps the request and offsets it had.
>
> On the PRO X3 the headset answers at address 0x23:
>
>   request:   50 23 08 00 03 1a 00 03 00 05 0a
>   reply:     50 23 0b 00 03 10 00 06 00 05 0a 64 64 00
>   power off: 50 23 05 00 03 00 00 00
>   power on:  50 23 05 00 03 00 00 01
>
> The power frames follow the same one byte shift, so the existing
> power handling works unchanged.
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Michael Neys <michael@neys.be>
> ---
>  drivers/hid/hid-ids.h              |  1 +
>  drivers/hid/hid-logitech-headset.c | 62 +++++++++++++++++++++++++++++++-=
------
>  2 files changed, 52 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
> index 9134e3ef7..f629cb585 100644
> --- a/drivers/hid/hid-ids.h
> +++ b/drivers/hid/hid-ids.h
> @@ -955,6 +955,7 @@
>  #define USB_DEVICE_ID_LOGITECH_Z_10_SPK        0x0a07
>  #define USB_DEVICE_ID_LOGITECH_AUDIOHUB 0x0a0e
>  #define USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED      0x0af7
> +#define USB_DEVICE_ID_LOGITECH_PRO_X3_LIGHTSPEED       0x0b45
>  #define USB_DEVICE_ID_LOGITECH_T651    0xb00c
>  #define USB_DEVICE_ID_LOGITECH_DINOVO_EDGE_KBD 0xb309
>  #define USB_DEVICE_ID_LOGITECH_CASA_TOUCHPAD   0xbb00
> diff --git a/drivers/hid/hid-logitech-headset.c b/drivers/hid/hid-logitec=
h-headset.c
> index 07261688a..8092d5d87 100644
> --- a/drivers/hid/hid-logitech-headset.c
> +++ b/drivers/hid/hid-logitech-headset.c
> @@ -19,8 +19,11 @@
>   * The receiver carries a consumer collection for the media keys and two=
 vendor
>   * collections. The battery answers on usage page 0xffa0, which exchange=
s fixed
>   * size frames on report 0x51. One request is enough, there is no handsh=
ake.
> + *
> + * Newer receivers use report 0x50 instead, which carries the address of=
 the
> + * headset in the second byte. Everything after it moves along by one by=
te, so
> + * the offsets below are for report 0x51 and a model adds its own header=
 size.
>   */
> -#define LOGI_HEADSET_REPORT_ID         0x51
>  #define LOGI_HEADSET_FRAME_SIZE                64
>
>  /* Every frame names its kind in the second byte. */
> @@ -28,9 +31,11 @@
>  #define LOGI_HEADSET_KIND_POWER                0x05
>  #define LOGI_HEADSET_KIND_BATTERY      0x0b
>
> -/* Offsets into a battery frame, which carries a tag of its own. */
> +/*
> + * Offsets into a battery frame, which carries a tag of its own: the ind=
ex of
> + * the battery feature on the headset.
> + */
>  #define LOGI_HEADSET_BATTERY_TAG       8
> -#define LOGI_HEADSET_BATTERY_TAG_VALUE 0x04
>  #define LOGI_HEADSET_BATTERY_LEVEL     10
>  #define LOGI_HEADSET_BATTERY_STATE     12
>  #define LOGI_HEADSET_STATE_CHARGING    0x02
> @@ -46,12 +51,39 @@
>  /* Wait between a power-on event and the request, so the radio link sett=
les. */
>  #define LOGI_HEADSET_WAKE_DELAY                HZ
>
> -static const u8 logi_headset_battery_request[] =3D {
> -       LOGI_HEADSET_REPORT_ID, 0x08, 0x00, 0x03, 0x1a, 0x00, 0x03, 0x00,=
 0x04, 0x0a
> +struct logi_headset_model {
> +       const u8 *request;      /* the battery request; its first byte is=
 the report ID */
> +       size_t request_len;
> +       u8 offset;              /* header bytes in front of the report 0x=
51 layout */
> +       u8 battery_tag;
> +};
> +
> +static const u8 logi_headset_pro_x_2_request[] =3D {
> +       0x51, 0x08, 0x00, 0x03, 0x1a, 0x00, 0x03, 0x00, 0x04, 0x0a
> +};
> +
> +static const struct logi_headset_model logi_headset_pro_x_2 =3D {
> +       .request =3D logi_headset_pro_x_2_request,
> +       .request_len =3D sizeof(logi_headset_pro_x_2_request),
> +       .offset =3D 0,
> +       .battery_tag =3D 0x04,
> +};
> +
> +/* Report 0x50, headset at address 0x23, battery feature at index 5. */
> +static const u8 logi_headset_pro_x3_request[] =3D {
> +       0x50, 0x23, 0x08, 0x00, 0x03, 0x1a, 0x00, 0x03, 0x00, 0x05, 0x0a
> +};
> +
> +static const struct logi_headset_model logi_headset_pro_x3 =3D {
> +       .request =3D logi_headset_pro_x3_request,
> +       .request_len =3D sizeof(logi_headset_pro_x3_request),
> +       .offset =3D 1,
> +       .battery_tag =3D 0x05,
>  };
>
>  struct logi_headset {
>         struct hid_device *hdev;
> +       const struct logi_headset_model *model;
>         struct power_supply *battery;
>         struct power_supply_desc desc;
>         struct delayed_work poll;
> @@ -140,8 +172,7 @@ static int logi_headset_ask(struct logi_headset *head=
set)
>         if (!frame)
>                 return -ENOMEM;
>
> -       memcpy(frame, logi_headset_battery_request,
> -              sizeof(logi_headset_battery_request));
> +       memcpy(frame, headset->model->request, headset->model->request_le=
n);
>
>         /* Same fallback as hidraw, for a device without an interrupt out=
 endpoint. */
>         ret =3D hid_hw_output_report(headset->hdev, frame, LOGI_HEADSET_F=
RAME_SIZE);
> @@ -176,17 +207,21 @@ static int logi_headset_raw_event(struct hid_device=
 *hdev,
>                                   struct hid_report *report, u8 *data, in=
t size)
>  {
>         struct logi_headset *headset =3D hid_get_drvdata(hdev);
> +       const struct logi_headset_model *model =3D headset->model;
>         unsigned long flags;
>         bool changed =3D false;
>
> -       if (size <=3D LOGI_HEADSET_BATTERY_STATE ||
> -           data[0] !=3D LOGI_HEADSET_REPORT_ID)
> +       if (size <=3D LOGI_HEADSET_BATTERY_STATE + model->offset ||
> +           data[0] !=3D model->request[0])
>                 return 0;
>
> +       /* From here on, the offsets are the same for every model. */
> +       data +=3D model->offset;
> +
>         spin_lock_irqsave(&headset->lock, flags);
>         switch (data[1]) {
>         case LOGI_HEADSET_KIND_BATTERY:
> -               if (data[LOGI_HEADSET_BATTERY_TAG] =3D=3D LOGI_HEADSET_BA=
TTERY_TAG_VALUE &&
> +               if (data[LOGI_HEADSET_BATTERY_TAG] =3D=3D model->battery_=
tag &&
>                     data[LOGI_HEADSET_BATTERY_LEVEL] <=3D 100) {
>                         headset->capacity =3D data[LOGI_HEADSET_BATTERY_L=
EVEL];
>                         headset->charging =3D data[LOGI_HEADSET_BATTERY_S=
TATE] =3D=3D
> @@ -238,6 +273,7 @@ static int logi_headset_probe(struct hid_device *hdev=
,
>                 return -ENOMEM;
>
>         headset->hdev =3D hdev;
> +       headset->model =3D (const struct logi_headset_model *)id->driver_=
data;
>         spin_lock_init(&headset->lock);
>         INIT_DELAYED_WORK(&headset->poll, logi_headset_poll);
>         hid_set_drvdata(hdev, headset);
> @@ -300,7 +336,11 @@ static void logi_headset_remove(struct hid_device *h=
dev)
>
>  static const struct hid_device_id logi_headset_devices[] =3D {
>         { HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
> -                        USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED) },
> +                        USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED),
> +         .driver_data =3D (kernel_ulong_t)&logi_headset_pro_x_2 },
> +       { HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
> +                        USB_DEVICE_ID_LOGITECH_PRO_X3_LIGHTSPEED),
> +         .driver_data =3D (kernel_ulong_t)&logi_headset_pro_x3 },
>         { }
>  };
>  MODULE_DEVICE_TABLE(hid, logi_headset_devices);
>
> ---
> base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
> change-id: 20261223-pro-x3-fd716eb6a94e
>
> Best regards,
> --
> Michael Neys <michael@neys.be>
>
>


--=20
M=C3=A9ven
