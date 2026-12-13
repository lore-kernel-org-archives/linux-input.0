Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198183;
	b=HhbFRsBr0wXeOGUTBn2qW/sgSZPiJhZySeZ5poppJ4AMnjfFlqqyNUjgHg9VyiErsTGG
	 fPFp9kbzMVpjUk4hyBff0nOG3K2/9EYRak0FRYSt5r+ylUJcGAvVS7C+/G73c/ik7ANGq
	 NUq9yaMyFfGkzvEB1yV2U/2Tcce4r3QH1fVsya4xj3SEGVqabWOy4UYoI5IUBzUeCakMk
	 6IfoDmDGlUH+KiPyXMtQCsalmigSiHQjMG/qgBjX96JdH4RMKwqrCXI/PS668i/DTyTHm
	 jfJRXnxV+XVEzHUhycM48eQu0q6GiI78cbXPBdW3iaNvZEmGqSQvma+q+HCwN622UeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/dP5ceaO+8d7XVTu7HzNXT+/15m7p0ITb0S+94pumO8=;
	b=zI005SwverhMjs6C5sqL71lLd7LYkE0/RXnyrIlZHRY4AFg/z8mJkrawhZ0N8iH3t7ul
	 Qv9FrWIc14OfzjfBY4rZK414pdmmcH4oNEhTezgu/pu+fJ2pWp1yczsAy8/WWr7jYHKkG
	 Puf8mEb+iq33Tk4IfpfrryChHGJcMP1vhTRkJrihcfqyp1ZCiw0VWjsTaahszSU4q6CJL
	 7W6V+NFtK7UbcxFDdY8LsGc1fsUpzZD7rBcPylcnxJ2TE019ByVWHrueu1nG4GEzpToJl
	 4D0+CgHO6T5onGPU7jtg2kSQ/d8nCYYSjLPrbvxHcSDgEdW8hU/bqH9SAlwHXAbrzSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EI07/8wz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A15B606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EI07/8wz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091611F00936;
	Sun, 13 Dec 2026 21:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198183;
	bh=/dP5ceaO+8d7XVTu7HzNXT+/15m7p0ITb0S+94pumO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EI07/8wzZb1rAsxxC7l98x+1ifE4F69Vq51EgWa5WHlNtWKCEp8PolqU7x0HR3kgB
	 JNkDkWmDU7n25gwOk7bgzBHKKTr3pNZ4l06/GP9FWy5jonTqlxYkp0el+0bk16llmB
	 CoyViiUBEoiy2SOY815W6hndE5higBjJUlIMOeipxXTz5brhqgovWrU8dKLWKLbIZu
	 5ap9u6qQH1Yqof4C3fhX7myJstVFRUNLqzkg5E/6hvUzXx1kQXVg+ArVVXiAw5fXQN
	 e9WX2BK66ZQRdKIAobPAIDqD0Hn1uGTi7u68b/UkvDmhb0O8fc+e166Ern1WjD1wYX
	 D9QRGdToBiBhQ==
Message-ID: <sashiko-outbox-267311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 10/20] HID: asus: add support for response curve
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-11-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-11-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:43:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] HID: asus: recursive hid_hw_power() self-deadlocks in
  reset_resume
- [Medium] HID: asus: ally_set_joystick_resp_curve() sends 0-based side
  byte
- [Low] HID: asus: ally_parse_u8_token() lacks delimiter check after
  digits
- [Low] HID: asus: duplicate enum ally_joystick_side duplicates enum
  ally_joystick
--

commit aa10bef86af64ba4e47eb1c50d75c0e985294c30
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support for response curve

This commit adds sysfs attributes to configure and restore left and right
joystick response curves on ROG Ally devices.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 0c5b26eeae251..338ec85eb9a11 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1635,6 +1651,242 @@ static struct device_attribute dev_attr_right_joy=
stick_anti_deadzone =3D
>  static struct device_attribute dev_attr_right_joystick_anti_deadzone_ran=
ge =3D
>  	__ATTR(anti_deadzone_range, 0444, right_joystick_anti_deadzone_range_sh=
ow, NULL);
> =20
> +enum ally_joystick_side {
> +	JOYSTICK_LEFT =3D 0,
> +	JOYSTICK_RIGHT,
> +};

[Severity: Low]
Can this reuse enum ally_joystick (ALLY_LEFT_JOYSTICK and
ALLY_RIGHT_JOYSTICK) defined earlier in this file for ally_anti_deadzones[],
rather than adding a second 0/1 joystick side enum?

[ ... ]

> +static int ally_set_joystick_resp_curve(struct hid_device *hdev,
> +					enum ally_joystick_side side,
> +					struct ally_joystick_resp_curve *curve)
> +{
> +	const u8 payload[] =3D {
> +		side,
> +		curve->entry_1.move, curve->entry_1.resp,
> +		curve->entry_2.move, curve->entry_2.resp,
> +		curve->entry_3.move, curve->entry_3.resp,
> +		curve->entry_4.move, curve->entry_4.resp
> +	};

[Severity: Medium]
Does CMD_SET_RESP_CURVE expect a 1-based joystick selector (0x01 for left,
0x02 for right) instead of the 0-based enum value?

Other multi-item selectors in the ROG Ally 0xD1 command set
(ALLY_GAMEPAD_MODE_* and enum btn_pair_index) are 1-based and mapped
separately from C array indices.  If CMD_SET_RESP_CURVE follows the same
convention, passing side directly sends 0x00 for the left stick and 0x01
for the right stick, which would reject left-stick updates and program the
left stick when writing the right-stick curve.  Mapping the enum to an
explicit wire selector byte avoids conflating the array index with the
protocol value.

[ ... ]

> +static int ally_parse_u8_token(const char *buf, size_t count, size_t *po=
s, u8 *val)
> +{
> +	char token[16];
> +	size_t n =3D 0;
> +
> +	while (*pos < count && isspace((unsigned char)buf[*pos]))
> +		(*pos)++;
> +
> +	if (*pos < count && buf[*pos] =3D=3D '+')
> +		token[n++] =3D buf[(*pos)++];
> +
> +	if (*pos >=3D count || !isdigit((unsigned char)buf[*pos]))
> +		return -EINVAL;
> +
> +	while (*pos < count && isdigit((unsigned char)buf[*pos])) {
> +		if (n >=3D sizeof(token) - 1)
> +			return -EINVAL;
> +		token[n++] =3D buf[(*pos)++];
> +	}
> +
> +	token[n] =3D '\0';
> +
> +	return kstrtou8(token, 10, val) ? -EINVAL : 0;
> +}

[Severity: Low]
Should ally_parse_u8_token() verify that the byte after the digits is
whitespace or the end of the buffer?

Because response_curve_store() calls this in a loop and kstrtou8() accepts
a leading '+', malformed inputs without separating whitespace such as
"0+0+33+33+66+66+100+100" are accepted as eight valid tokens instead of
returning -EINVAL.  Checking that *pos =3D=3D count or
isspace((unsigned char)buf[*pos]) after the digit loop would enforce
whitespace separation.

[ ... ]

> @@ -2150,6 +2407,23 @@ static int hid_asus_ally_init(struct hid_device *h=
dev)
>  			if (ret < 0)
>  				hid_warn(hdev, "Failed to restore anti-deadzone: %d\n", ret);
>  		}
> +
> +		/*
> +		 * The MCU does not keep the response curve across a reset.
> +		 * A sysfs write validates the curve before it is recorded, so the
> +		 * cache always holds one the controller accepted.
> +		 */
> +		if (ally_prefs.initialized && ally_prefs.resp_curve_support) {
> +			ret =3D ally_set_joystick_resp_curve(hdev, JOYSTICK_LEFT,
> +							   &ally_prefs.left_curve);
> +			if (ret < 0)
> +				hid_warn(hdev, "Failed to restore left response curve: %d\n", ret);
> +
> +			ret =3D ally_set_joystick_resp_curve(hdev, JOYSTICK_RIGHT,
> +							   &ally_prefs.right_curve);
> +			if (ret < 0)
> +				hid_warn(hdev, "Failed to restore right response curve: %d\n", ret);
> +		}
>  	}

[Severity: High]
Can restoring the response curves in hid_asus_ally_init() self-deadlock
during USB runtime reset-resume?

When the device autosuspends and a sysfs write triggers runtime resume,
asus_reset_resume() runs while parent udev->dev is in RPM_RESUMING:

response_curve_store()
  hid_hw_power(hdev, PM_HINT_FULLON)
    rpm_resume(&intf->dev, RPM_GET_PUT)
      rpm_resume(&udev->dev, 0)          (udev->dev -> RPM_RESUMING)
        usb_runtime_resume()
          ... -> asus_reset_resume()
            hid_asus_ally_reset_resume()
              hid_asus_ally_init()
                ally_set_joystick_resp_curve()
                  ally_gamepad_send_packet()
                    asus_kbd_set_report()
                      hid_hw_power(hdev, PM_HINT_FULLON)
                        rpm_resume(&intf->dev, RPM_GET_PUT)
                          rpm_resume(&udev->dev, 0)  <-- sleeps forever

Because udev->dev is already RPM_RESUMING, the nested rpm_resume() sleeps
forever in TASK_UNINTERRUPTIBLE waiting for itself to finish resuming,
hanging the thread and subsequent USB and sysfs access until reboot.  Note
that hid_asus_ally_reset_resume() and hid_asus_ally_init() also call
hid_hw_power(hdev, PM_HINT_FULLON) directly on this same path.  The
reset-resume path should avoid hid_hw_power() and send packets through a
PM-free transfer helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D10
