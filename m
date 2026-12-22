Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930547;
	b=1Ij1taB419w+t59HTx12zDGtZImqcsUgw5TUDH+dh3hBbYSlpsHYl+tWKa3dRPpvmgWX
	 n3s07QLQQeGPkbQ2f6mIWbfJNnllKyH5Xq2NFddfg8pUinvlF/CGsyMb+5Pnynfa5+ZWL
	 R3YwqxdMI9d43ny+MjyHxhImeJUryMU/4cHX94kowN1+1Lnt+QLLAZDnsSpczGUVaK36T
	 NLCngA/24JhwGDzjGerDV8+YmqNFkAOiorydtcodwBfeUFEETP425haExflHjuTcNT1/d
	 rYH+0FQrhh/yGLc/GKLqq/H5yJ6C/jbXG9YcXB+BX/9KXHQyrlHASQ4Y7hZGzZiO4IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DDHrza1nJu7cJSw/gMul1z3tZCY/tAZ/OtAdL3zOjNw=;
	b=RxfFFryQ9glPWy2tV9IoBOWCFra+zY5SUlmAgp9/66Q3QYIDtvk8cJVeQ7v94upEY5Yg
	 SyB7uqHRDP8wrLID7hXePPujwbQWpUiMtTy0I0h9VR8nEzXYJV3RoBL0hjGqsBoFvdsp8
	 8m6bAffSQdzh7HlUvL+pkiCcwYGis2OTgRpMdlRDw6dVgLOc/U3OB75neVsSxs80HthXt
	 JVlhne8lE9vOcJgelrp+DUreHG1yralMU6NQgbzh4ATPwUgFgITCcB7pjbIiVeIVSoM0y
	 fAHayHA01ULeqKeRxXtcVybfnSgldeBlcnE2WbPlbakiKCUosOHb8W2KlZ4jhSWD+Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loeZSeQw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DF7606A31A
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 09:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loeZSeQw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACCF71F000D9;
	Tue, 22 Dec 2026 09:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930546;
	bh=DDHrza1nJu7cJSw/gMul1z3tZCY/tAZ/OtAdL3zOjNw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=loeZSeQw8Tqr9gWLbyEN4ikLlXnqAo8x+TbK2aQL4FAatXZu2vdHNf2ToPe/uodS2
	 OeHYeq8IFxXBaECYn3ZuJ2oQwCxKD4Tb4Sc+yyT89h24KwqxTaRZvhas7UQCYb6LdZ
	 drJ6y3uqPeGOuv6wV7+hrS3avrCJSZce4WALLySB4dFFWRRAgeH6uepWZcA/prqo4w
	 95kbXYccpJWVUR5rJqAwcSKKZzQ9a7h1f2LYbvP7S0as5YJ+lYsUUvhh7M4S5orf+j
	 T4fmvVgldDWeMIK8pIIVG6Nd3ruc8mM0rbqOnc31yGvfLMZIFc0LuclKkWdJ7V81Sk
	 I2bciG9W6mh1Q==
Message-ID: <sashiko-outbox-284046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] HID: lenovo: add fn+F7 display switch support
 for X12 and X13 Folio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vishnu Sankar" <vishnuocv@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222085726.8339-1-vishnuocv@gmail.com>
References: <20261222085726.8339-1-vishnuocv@gmail.com>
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
Date: Tue, 22 Dec 2026 09:09:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: lenovo: unconditional 0xa4 report without capability or
  error check
- [Medium] HID: lenovo: lenovo_reset_resume() sends report 0xa4 to all
  interfaces
- [Medium] HID: lenovo: lenovo_driver omits resume() for X12/X13 Fn+F7
  mode
--

commit 1ba0f642a4091eb246072405ee03b830ec190f61
Author: Vishnu Sankar <vishnuocv@gmail.com>

HID: lenovo: add fn+F7 display switch support for X12 and X13 Folio

This commit adds support for switching ThinkPad X12 and X13 detachable
folio keyboards into a dedicated Fn+F7 vendor hotkey mode via feature
report 0xa4 and mapping the resulting 0x15 raw report to
KEY_SWITCHVIDEOMODE.

> diff --git a/drivers/hid/hid-lenovo.c b/drivers/hid/hid-lenovo.c
> index c53e2143c6c70..f010ac9a1efa9 100644
> --- a/drivers/hid/hid-lenovo.c
> +++ b/drivers/hid/hid-lenovo.c

[ ... ]

> @@ -608,6 +609,34 @@ static int lenovo_send_cmd_cptkbd(struct hid_device =
*hdev,
>  	return ret < 0 ? ret : 0; /* BT returns 0, USB returns sizeof(buf) */
>  }
> =20
> +/* X12/X13 folio Fn+F7 reporting mode: feature report 0xa4, [id, mode]. =
*/
> +#define TP_X12_FEATURE_HOTKEY_MODE	0xa4
> +#define TP_X12_MODE_DEDICATED_HOTKEY	0x01
> +
> +/*
> + * Select how the X12/X13 detachable folio reports Fn+F7 (display switch=
):
> + * a dedicated vendor hotkey (report ID 0x15) instead of the default
> + * Super+P key chords.
> + */
> +static int lenovo_send_hotkey_mode_tp10ubkbd(struct hid_device *hdev, u8=
 mode)
> +{
> +	unsigned char *buf;
> +	int ret;
> +
> +	buf =3D kzalloc(2, GFP_KERNEL);
> +	if (!buf)
> +		return -ENOMEM;
> +
> +	buf[0] =3D TP_X12_FEATURE_HOTKEY_MODE;
> +	buf[1] =3D mode;
> +
> +	ret =3D hid_hw_raw_request(hdev, TP_X12_FEATURE_HOTKEY_MODE, buf, 2,
> +				 HID_FEATURE_REPORT, HID_REQ_SET_REPORT);
> +
> +	kfree(buf);
> +	return ret < 0 ? ret : 0;
> +}

[Severity: Medium]
Should lenovo_send_hotkey_mode_tp10ubkbd() check whether the device
actually advertises feature report 0xa4 before sending it?

The commit message says the driver detects whether the capability is
present, but neither this helper nor its callers check
report_id_hash[TP_X12_FEATURE_HOTKEY_MODE] in
hdev->report_enum[HID_FEATURE_REPORT].

hid_hw_raw_request() sends a synchronous usb_control_msg() without
consulting report_id_hash.  On older firmware without report 0xa4, this
issues an unsupported SET_REPORT on every probe and reset-resume, risking
STALLs or 5-second USB_CTRL_SET_TIMEOUT delays.

Also, returning (ret < 0 ? ret : 0) treats short transfers (ret !=3D 2) as
success, unlike lenovo_read_led_state_tp10ubkbd() which returns -EIO,
and both callers silently ignore the return value.

[ ... ]

> @@ -1682,6 +1732,13 @@ static int lenovo_reset_resume(struct hid_device *=
hdev)
>  			lenovo_features_set_cptkbd(hdev);
> =20
>  		break;
> +	case USB_DEVICE_ID_LENOVO_X12_TAB:
> +	case USB_DEVICE_ID_LENOVO_X12_TAB2:
> +	case USB_DEVICE_ID_LENOVO_X13_TAB:
> +		lenovo_send_hotkey_mode_tp10ubkbd(hdev,
> +						  TP_X12_MODE_DEDICATED_HOTKEY);
> +		break;
> +
>  	default:
>  		break;
>  	}

[Severity: Medium]
Does lenovo_reset_resume() send feature report 0xa4 to every bound HID
interface on X12 and X13 keyboards instead of only the vendor interface?

During probe, lenovo_probe_tp10ubkbd() filters for output report
application 0xffa00001 and leaves drvdata NULL on all other interfaces.
On reset-resume, hid_reset_resume() calls lenovo_reset_resume() once per
bound USB interface.

Without guarding on hid_get_drvdata(hdev) (or the vendor interface),
non-vendor interfaces such as the standard keyboard interface also
receive feature report 0xa4, which can cause STALLs or 5-second
USB_CTRL_SET_TIMEOUT delays on resume.

[Severity: Medium]
Should lenovo_driver also wire up a .resume callback instead of only
handling .reset_resume?

lenovo_driver leaves .resume unset, so on a normal non-reset USB resume
(such as S0ix/s2idle with port power kept or USB runtime autosuspend),
hid_resume_common() -> hid_driver_resume() is a no-op and
lenovo_send_hotkey_mode_tp10ubkbd() never runs.

If the folio firmware clears its dedicated hotkey mode across a non-reset
suspend, Fn+F7 will silently revert to Super+P until the keyboard is reset
or re-attached.  This also does not match the commit message claim that
the mode is enabled on resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222085726.8339=
-1-vishnuocv@gmail.com?part=3D1
