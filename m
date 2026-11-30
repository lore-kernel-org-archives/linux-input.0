Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796080821;
	b=XgDVOSq93rstBWcTUcsoDMvylWnOb3kHVFoiE/g7erTrNrjdNW9BGuW5rLXV7DLdEVn+
	 l7dLU3dhJr6idU1tEIg8X36QffOW7gimWJsndDxJPg5Ns6sXqURgGf1+QUfCalr3BV8WU
	 qn2+8+RXDUP/pVJFT8DAAkTH0bG6o2JWJz+Vq/IXUKo1S7tvbnA8zWFWMW010Tw1r9itJ
	 SxJBsq5ZyV9rLRjARzE1Tgg1WagKmAsTHtj/bvHW9YhYTv2YgaajALwfLr4ykKMjPfZFO
	 g3GoFoCSjaLfkpCnwcOL3RppdRwEkbKaZ74M7u/WeVwfcgJXCJRppc3H7T1RvWAjifw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8aXdrwCg81ot+hmsUMJ1mVJGAs6ErEV7E5Oegk18Wpo=;
	b=mPHT2exUTxVwyavv2veMWx9k73U9phGQSCQMn7fNJ7MnCbJFmvUxX04a0PReETmgIBAy
	 24rcE2R6mlAjR8Xd9I3EXjkpfiJ0NRyLznvnJXkkY4bTOsKxMCFFjidagHhFmiUjGGbOD
	 msIrPKfmPRsoaUsmXQRgvUDXCndkAUwGjCfCh/ioazqac6Oydm6Ou7YQB3c1+X5q2gvK8
	 +kr29LyVQltUZvSvkMq4UZVntRSePmd1TO18rBxwuO7G1qV0CjO/qonYznjBT/+G+rtyn
	 tQRu/zDNVY8uUesUC20kCby9oJz1XR+v0+NQ2mGUAajCerL3rOo3TnhIMHhEFWGuEvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfH1j6Us;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440E4606A327
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 23:20:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440E4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfH1j6Us
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92100b756b0so84680996d6.3
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 15:20:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796080819; cv=none;
        d=google.com; s=arc-20260327;
        b=fJSmas0F2W2gAP+Xoe8gSrFtwikthYMDTbhAEUZLYxwpbcvdEnoYxJyu6QnHGJkdQM
         uckmdxU5FCz7iAqApp55J1LafCaKN3ayzREU0zyU+lSAH7JkePwQBmat1nVl76N2LFpE
         WPNqTXMyhKBl+I49EcIiJvT5n2dygKShMvYo2dTDTyNTW47Bv6MYIX3MB1fOFOtnPGN/
         N+uhZkPOCLiteRvgGwR8/muIVT7LZNkw6u7ZP4JdjSszmoWobboXN9zOc1mvf1No7SUr
         Bw5vATqtbupWp5yhQShT+nsFzebi6zwnXH8ppMS73KaC0B9VHuS0O08PcC48aO3Fcy6W
         VvuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8aXdrwCg81ot+hmsUMJ1mVJGAs6ErEV7E5Oegk18Wpo=;
        fh=Q4GqqdfxmIod0qN7cWMxR/Xo1LxU8GTJRLN/ZnNpkUI=;
        b=KnNBJTkGOLymXjDN3YhEZnUTGsTt6cTBrSqZjR1MxEeDgAZyLuNQeKuf+racFpilG9
         povz4AFXFtVnh9nKHsdXcR7czUV6cj41p5370wyP+CnnCvYpmXY6rBYxCfnYrMZKqgR1
         pb/6h4HzZstwZXeBMU5H7zn5lJLd+yJWauTr7VxLXQd8KlfUBBV9d1fJqmIH0JTAKcSg
         DIZky1pP26OceJceXzMYspvNIIKYumYm1iHFm5deMLNo+TKUUKKjH3SJbmSfPK027/HG
         m2TwavCvaA8i1wXB17+qthC+d4hurbnUP4Ygbe9Ec22SCVO8bxR0NHdqNpAE1A/PL1nx
         wVTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796080819; x=1796685619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8aXdrwCg81ot+hmsUMJ1mVJGAs6ErEV7E5Oegk18Wpo=;
        b=bfH1j6UsmS77plU9enQGa3/G3p7AgyoG1+DJx/6eFZ17c2qh75vjpgg2QJno89+5ZN
         4kU3ij8z1KsRiBHbzqZWLKq9pR8I/rVtkl+O3TQaHYUoa2amSLwz2akS7N0YpYwm4TeR
         G0esCOFM5llBI7X/g+N2Exeq8WTMCkNRFl4hDS4Gp+bzQFII1JfGOx5+9wgGSjHzhnTb
         R/nrNdb+64lceOz28If5T+n1+PLYARloqNZIiAW6yG9vI5PcgB0mk9Cm9mSbrebF0qRF
         CgahGlfJu7gEsINbqDjhWn9TydSFL9bKODiuwvge1ko1cIjISrza1Jpjl8gwUrC9CC5U
         gKlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796080819; x=1796685619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aXdrwCg81ot+hmsUMJ1mVJGAs6ErEV7E5Oegk18Wpo=;
        b=pxIH8j/YmKP+quw7gKUP1fQvyrkxyu2D/zpqnfdiWs/kDpZSRKQTNRgoQ2XsSolcsl
         7LxFkd8JgmcPgBu8bTZEMxh3iUCMksbZXQAXtzSUdZRkbrGJZ1YDNX8bxSTdk2tsqR/B
         ri++NZJ5YnhKRMGDzSiP1cHOmHER639nUd2VJBXpcI7JKk609PasPvvv+jfYJ51zuE7c
         WLZCtZjF52ux2S3wrJ1vGq7GX30yACnMreZu19fNMp54FdNyPykHUbWoeIiLOVkdi7M1
         /GDmQSEd2CGXEcouEuviHkH+CMb++MYCnH/xRrYET7210x8rd1ZRHnCkP81NhjUT1aUb
         xWew==
X-Forwarded-Encrypted: i=1; AL+hErEcByK+ukgv9VXKzeoKJnNPgYUDVeEIk/dqUqlqau3O+IxrpwQo/MM1A0pM61wiV/ME/6sj8I7GM95hmQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tb9xjFZcnmYJfEh/u2rXCzccSL2g/abJr22au/+Esi3bSf23t
	WDvbg9dyCtUuNLLIHJldjx3Hgx3E1HhgkOZFMSEDBC008UOnOr3fpVMu+8lRrYi1zj8ZqBn/vYN
	ItcRLziM1aSB8Mah9ZiqLeOQbtD8u3O4=
X-Gm-Gg: AZFdTZd5tbyrxvqucgw36Qg0mXk5qV80ywcS92kv7a7R5cKhGSlcRfaxO1j/b02uipM
	Th+qStOwowR9VpZCfPlMGOp/aadW4aieQJnTt8h/w/fbvDt0LPeMR328GL0+vne2VLI9iW/6Atf
	FB8N8kn+N+5fC6UwMHi4+XJ56rrOvrH6c9dovj2kzBq40J551ZIXw5tdyjSayIzHM4+8nIBcdO3
	qJpI4TgwjnrKyYgXuh26+9eL5BjOuvC1V4QzOnBvaQ7xVRmIOz6K2NXRFC/VIyvbPOIUNf9OFZj
	8MiDoJ4iJcC2jBE9B7MqF+6Mb2bYxJPWc5790Wfzc9+j+8D5jEjkq/iMTHWqtKys8nzVA7gc/14
	bKBeT+JisGMqbbPqFBqTEXb55opUIWgnPw0od
X-Received: by 2002:a05:6214:ca6:b0:921:a569:5349 with SMTP id
 6a1803df08f44-921a56953camr138057146d6.20.1796080819032; Mon, 30 Nov 2026
 15:20:19 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126024337.4168845-1-svv@google.com> <20261126024337.4168845-4-svv@google.com>
In-Reply-To: <20261126024337.4168845-4-svv@google.com>
From: Jason Gerecke <killertofu@gmail.com>
Date: Mon, 30 Nov 2026 15:20:07 -0800
X-Gm-Features: Aa3M54rfXQANU2KjyWQH5fPp5VHxg3saJMBM3BHYVtoW-KIBbEeMez27CrXOVh8
Message-ID: <CANRwn3Q3D3h2KaNWE7AVnhA-jw=iLwqaVQCp-awVgQFXOgNJ8w@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] HID: wacom: report ABS_TWIST alongside ABS_Z for
 pen twist
To: Siarhei Vishniakou <svv@google.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 6:43=E2=80=AFPM Siarhei Vishniakou <svv@google.com>=
 wrote:
>
> Historically, Wacom tablets reported stylus barrel rotation (twist) via
> ABS_Z because a dedicated evdev axis did not exist, with the zero point
> offset by +1/4 revolution so that 0 aligns with the tablet's left (-X)
> edge for compatibility with legacy userspace.
>
> Now that ABS_TWIST is defined, report pen twist on ABS_TWIST using the
> standard HID coordinate system (zero at the top/-Y edge, increasing
> clockwise), while keeping the shifted ABS_Z axis for backwards
> compatibility with existing applications.
>
> Signed-off-by: Siarhei Vishniakou <svv@google.com>
> ---
> Changes since v1:
> - Added comments explaining the forced angular resolution_code in
>   wacom_map_usage(), the order-dependent double-mapping in
>   wacom_wac_pen_usage_mapping(), and explicit ABS_Z emission in
>   wacom_wac_pen_event() (Jason).
> - Emit un-offset twist (zero at top/-Y, matching ABS_TWIST
>   documentation and HID_DG_TWIST) on ABS_TWIST across all three pen
>   rotation paths (wacom_intuos_general, wacom_intuos_pro2_bt_pen,
>   wacom_wac_pen_event), while preserving the +1/4 revolution offset
>   (zero at left/-X) on ABS_Z for backwards compatibility.
>

Thanks for the revision, and glad you caught that ABS_Z is offset from
ABS_TWIST. It all looks good to me!

Reviewed-by: Jason Gerecke <jason.gerecke@wacom.com>

Jason (she/they)
---
Now instead of four in the eights place /
you=E2=80=99ve got three, =E2=80=98Cause you added one  /
(That is to say, eight) to the two,     /
But you can=E2=80=99t take seven from three,    /
So you look at the sixty-fours....

>  drivers/hid/wacom_wac.c | 94 +++++++++++++++++++++++++++++++----------
>  1 file changed, 72 insertions(+), 22 deletions(-)
>
> diff --git a/drivers/hid/wacom_wac.c b/drivers/hid/wacom_wac.c
> index ab89a11d6740..a57aa95b2d80 100644
> --- a/drivers/hid/wacom_wac.c
> +++ b/drivers/hid/wacom_wac.c
> @@ -769,8 +769,10 @@ static void wacom_exit_report(struct wacom_wac *waco=
m)
>                 input_report_key(input, BTN_STYLUS2, 0);
>                 input_report_key(input, BTN_TOUCH, 0);
>                 input_report_abs(input, ABS_WHEEL, 0);
> -               if (features->type >=3D INTUOS3S)
> +               if (features->type >=3D INTUOS3S) {
>                         input_report_abs(input, ABS_Z, 0);
> +                       input_report_abs(input, ABS_TWIST, 0);
> +               }
>         }
>         input_report_key(input, wacom->tool[idx], 0);
>         input_report_abs(input, ABS_MISC, 0); /* reset tool id */
> @@ -943,11 +945,22 @@ static int wacom_intuos_general(struct wacom_wac *w=
acom)
>         case 0x05:
>                 /* Rotation packet */
>                 if (features->type >=3D INTUOS3S) {
> +                       int twist, rot;
> +
>                         /* I3 marker pen rotation */
>                         t =3D (data[6] << 3) | ((data[7] >> 5) & 7);
> -                       t =3D (data[7] & 0x20) ? ((t > 900) ? ((t-1) / 2 =
- 1350) :
> -                               ((t-1) / 2 + 450)) : (450 - t / 2) ;
> -                       input_report_abs(input, ABS_Z, t);
> +                       twist =3D (data[7] & 0x20) ? (int)((t - 1) / 2) :
> +                               -(int)(t / 2);
> +                       input_report_abs(input, ABS_TWIST, twist);
> +
> +                       /*
> +                        * Shift zero point from top (-Y) to left (-X) fo=
r
> +                        * legacy ABS_Z compatibility.
> +                        */
> +                       rot =3D twist + 450;
> +                       if (rot > 899)
> +                               rot -=3D 1800;
> +                       input_report_abs(input, ABS_Z, rot);
>                 } else {
>                         /* 4D mouse 2nd packet */
>                         t =3D (data[6] << 3) | ((data[7] >> 5) & 7);
> @@ -1365,10 +1378,12 @@ static void wacom_intuos_pro2_bt_pen(struct wacom=
_wac *wacom)
>
>                         if (wacom->features.type =3D=3D INTUOSP2_BT ||
>                             wacom->features.type =3D=3D INTUOSP2S_BT) {
> -                               /* Fix rotation alignment: userspace expe=
cts zero at left */
> -                               int16_t rotation =3D
> -                                       (int16_t)get_unaligned_le16(&fram=
e[9]);
> -                               rotation +=3D 1800/4;
> +                               s16 twist =3D (s16)get_unaligned_le16(&fr=
ame[9]);
> +                               /*
> +                                * Legacy ABS_Z expects zero at left (-X)=
, while
> +                                * hardware and ABS_TWIST use zero at top=
 (-Y).
> +                                */
> +                               int rotation =3D twist + 1800 / 4;
>
>                                 if (rotation > 899)
>                                         rotation -=3D 1800;
> @@ -1377,6 +1392,7 @@ static void wacom_intuos_pro2_bt_pen(struct wacom_w=
ac *wacom)
>                                                  (signed char)frame[7]);
>                                 input_report_abs(pen_input, ABS_TILT_Y,
>                                                  (signed char)frame[8]);
> +                               input_report_abs(pen_input, ABS_TWIST, tw=
ist);
>                                 input_report_abs(pen_input, ABS_Z, rotati=
on);
>                                 input_report_abs(pen_input, ABS_WHEEL,
>                                                  get_unaligned_le16(&fram=
e[11]));
> @@ -1914,9 +1930,14 @@ static void wacom_map_usage(struct input_dev *inpu=
t, struct hid_usage *usage,
>         int resolution_code =3D code;
>         int resolution;
>
> -       if (equivalent_usage =3D=3D HID_DG_TWIST) {
> -               resolution_code =3D ABS_RZ;
> -       }
> +       /*
> +        * HID_DG_TWIST is double-mapped to both ABS_Z (for backwards
> +        * compatibility) and ABS_TWIST. Force a radial axis code here so
> +        * hidinput_calc_abs_res() computes angular resolution (units/rad=
ian)
> +        * even when configuring ABS_Z, which it otherwise treats as line=
ar.
> +        */
> +       if (equivalent_usage =3D=3D HID_DG_TWIST)
> +               resolution_code =3D ABS_TWIST;
>
>         resolution =3D hidinput_calc_abs_res(field, resolution_code);
>
> @@ -2385,7 +2406,16 @@ static void wacom_wac_pen_usage_mapping(struct hid=
_device *hdev,
>                 wacom_map_usage(input, usage, field, EV_ABS, ABS_TILT_Y, =
0);
>                 break;
>         case HID_DG_TWIST:
> +               /*
> +                * Map HID_DG_TWIST twice for backwards compatibility wit=
h
> +                * legacy userspace that expects pen twist on ABS_Z. The =
order
> +                * matters: the latter call overwrites usage->type and
> +                * usage->code to point to ABS_TWIST, which prevents
> +                * wacom_wac_pen_event() from automatically emitting ABS_=
Z;
> +                * ABS_Z is emitted explicitly there instead.
> +                */
>                 wacom_map_usage(input, usage, field, EV_ABS, ABS_Z, 0);
> +               wacom_map_usage(input, usage, field, EV_ABS, ABS_TWIST, 0=
);
>                 break;
>         case HID_DG_ERASER:
>                 input_set_capability(input, EV_KEY, BTN_TOOL_RUBBER);
> @@ -2492,15 +2522,9 @@ static void wacom_wac_pen_event(struct hid_device =
*hdev, struct hid_field *field
>                 }
>                 return;
>         case HID_DG_TWIST:
> -               /* don't modify the value if the pen doesn't support the =
feature */
> -               if (!wacom_is_art_pen(wacom_wac->id[0])) return;
> -
> -               /*
> -                * Userspace expects pen twist to have its zero point whe=
n
> -                * the buttons/finger is on the tablet's left. HID values
> -                * are zero when buttons are toward the top.
> -                */
> -               value =3D wacom_offset_rotation(input, usage, value, 1, 4=
);
> +               /* don't report twist if the pen doesn't support the feat=
ure */
> +               if (!wacom_is_art_pen(wacom_wac->id[0]))
> +                       return;
>                 break;
>         case WACOM_HID_WD_SENSE:
>                 wacom_wac->hid_data.sense_state =3D value;
> @@ -2588,10 +2612,29 @@ static void wacom_wac_pen_event(struct hid_device=
 *hdev, struct hid_field *field
>                 return;
>
>         /* send pen events only when the pen is in range */
> -       if (wacom_wac->hid_data.inrange_state)
> +       if (wacom_wac->hid_data.inrange_state) {
>                 input_event(input, usage->type, usage->code, value);
> -       else if (wacom_wac->shared->stylus_in_proximity && !wacom_wac->hi=
d_data.sense_state)
> +               if (equivalent_usage =3D=3D HID_DG_TWIST) {
> +                       /*
> +                        * wacom_wac_pen_usage_mapping() double-maps
> +                        * HID_DG_TWIST to both ABS_Z and ABS_TWIST, but
> +                        * usage->type and usage->code can only hold one
> +                        * mapping (ABS_TWIST). The input_event() above e=
mits
> +                        * ABS_TWIST using the un-offset HID value (zero =
when
> +                        * buttons are toward the top, -Y). Also report o=
n
> +                        * ABS_Z for backwards compatibility, shifted so =
its
> +                        * zero point is on the tablet's left (-X) as leg=
acy
> +                        * userspace expects.
> +                        */
> +                       value =3D wacom_offset_rotation(input, usage, val=
ue, 1, 4);
> +                       input_report_abs(input, ABS_Z, value);
> +               }
> +       } else if (wacom_wac->shared->stylus_in_proximity &&
> +                  !wacom_wac->hid_data.sense_state) {
>                 input_event(input, usage->type, usage->code, 0);
> +               if (equivalent_usage =3D=3D HID_DG_TWIST)
> +                       input_report_abs(input, ABS_Z, 0);
> +       }
>  }
>
>  static void wacom_wac_pen_pre_report(struct hid_device *hdev,
> @@ -3807,6 +3850,7 @@ void wacom_setup_device_quirks(struct wacom *wacom)
>                 __clear_bit(BTN_TOOL_PENCIL, wacom_wac->pen_input->keybit=
);
>                 __clear_bit(BTN_TOOL_AIRBRUSH, wacom_wac->pen_input->keyb=
it);
>                 __clear_bit(ABS_Z, wacom_wac->pen_input->absbit);
> +               __clear_bit(ABS_TWIST, wacom_wac->pen_input->absbit);
>                 __clear_bit(ABS_DISTANCE, wacom_wac->pen_input->absbit);
>                 __clear_bit(ABS_TILT_X, wacom_wac->pen_input->absbit);
>                 __clear_bit(ABS_TILT_Y, wacom_wac->pen_input->absbit);
> @@ -3889,6 +3933,8 @@ int wacom_setup_pen_input_capabilities(struct input=
_dev *input_dev,
>         case CINTIQ_COMPANION_2:
>                 input_set_abs_params(input_dev, ABS_Z, -900, 899, 0, 0);
>                 input_abs_set_res(input_dev, ABS_Z, 287);
> +               input_set_abs_params(input_dev, ABS_TWIST, -900, 899, 0, =
0);
> +               input_abs_set_res(input_dev, ABS_TWIST, 287);
>                 wacom_setup_cintiq(wacom_wac);
>                 break;
>
> @@ -3901,6 +3947,8 @@ int wacom_setup_pen_input_capabilities(struct input=
_dev *input_dev,
>         case INTUOS4S:
>                 input_set_abs_params(input_dev, ABS_Z, -900, 899, 0, 0);
>                 input_abs_set_res(input_dev, ABS_Z, 287);
> +               input_set_abs_params(input_dev, ABS_TWIST, -900, 899, 0, =
0);
> +               input_abs_set_res(input_dev, ABS_TWIST, 287);
>                 fallthrough;
>
>         case INTUOS:
> @@ -3921,6 +3969,8 @@ int wacom_setup_pen_input_capabilities(struct input=
_dev *input_dev,
>
>                 input_set_abs_params(input_dev, ABS_Z, -900, 899, 0, 0);
>                 input_abs_set_res(input_dev, ABS_Z, 287);
> +               input_set_abs_params(input_dev, ABS_TWIST, -900, 899, 0, =
0);
> +               input_abs_set_res(input_dev, ABS_TWIST, 287);
>
>                 wacom_setup_intuos(wacom_wac);
>                 break;
> --
> 2.56.1.911.g883d8bcb20-goog
>
