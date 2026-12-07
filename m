Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651776;
	b=0URRgHGwsgHE6A2ML5pQN8fEDYG+4i6twp50goxvRNHsK3XwskVOJ50ApTGXn8DrUEjV
	 30EmQYpT/63V5CVevUadmHzkQH3hU41Mf4/CjSyouCDh3fXttTJACt1N4UHOLpt4mhVP0
	 m6wNxJAK9In3rGo9AV+VMHmnoPM2n6cKDGDQqlyp0rWFDJNw8AqW1HhG/1reL/oj+izOn
	 oHwgh7G+DSWGYN55YboLcWL+QUabD6GVrDjfMUgJHeMpmS34uLelMUJoWMlPFUgg/cOuK
	 MuZEqyDFKk9dmpXAD/jNoZRQ67CfUGhRPs6Oztx77n+A/yCSz/GePZgwn26vkH5/HbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZNX5OyIjnfKgLTbF6S6r+NXNzRTrk7fdNrCpO/7W124=;
	b=YjKRkcUHaJOCd2pB83MH4qrnQoA1jE6No4DP8i1xatgapk0DXwrfub+RQTdWRie/8yoO
	 TG9NtNxMz5uE9QIKr9sOUi1tSgje0tT+A+1+OE+ci61ZS5fOxYUrtkk7GNl6axA+QdqPf
	 yC7RVsyUGQQPg6y9e288pnjnLs4sRWCs4Y4w9/XWXQ438vVs9JDSgdi2Osv+0rXeHTRXt
	 H7umww4TwR9KUYWSHlXLAG7K5EuCjxeYD6B7kgbI7Mfxzq74yAFmvoYruBNHfQQ6TcBT6
	 Tpc6d4CZzXmxIYqbLD7eWeP9ZmQJWZPwh2msRfQX+tjd2nxP2hFwiA7EcRCjbCGEEkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyu4aqac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB95606A683;
	Mon,  7 Dec 2026 13:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fyu4aqac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8FA1F00A14;
	Mon,  7 Dec 2026 13:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651776;
	bh=ZNX5OyIjnfKgLTbF6S6r+NXNzRTrk7fdNrCpO/7W124=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fyu4aqacZj79cNi8JN7qs1KvfzAuOSmotYHssy62C1O0kEFAeNxgN3gSqwVJaoZXY
	 mytzc5q1hi/0UWkom1HZS5MvxZVT8dcq9KmZ+PA8g4TjUrOUZM7l7Az3jEckNgbmVs
	 z+amZM8obHlreARtJma9Or2RE6qknMMWziUVikmXihsF60bCyTpqWFxT4R2MHSIvrD
	 19xvib+emFez7E2ftsxY94UuKkW+BUyXlroiegwLL+q5nrgPvPySDgR2Fn5vpmhaQ+
	 /jpJbiZMH9kqLrrXa+EXyK7Lm+sQfD/hRwz9yLkgLA19EishB9XLxzvn3BCstLHq+1
	 dOkoaP2cuCTtg==
Message-ID: <sashiko-outbox-254182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/8] HID: apple: Add support for DockChannel HID
 keyboards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Reeves" <michael.reeves077@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-5-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
 <20261207-b4-apple-mtp-keyboard-v6-5-5981a5a9700d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:56:15 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: apple: HID-BPF rdesc fixup wipes
  HID_GROUP_APPLE_DOCKCHANNEL
- [Low] HID: apple: undocumented hid_info() rewrite in
  apple_input_configured()
--

commit f6172fb2a0434f35ecb7bbc5b17a9ad71f258675
Author: Michael Reeves <michael.reeves077@gmail.com>

HID: apple: Add support for DockChannel HID keyboards

This commit adds HID_GROUP_APPLE_DOCKCHANNEL, matches host-bus
DockChannel keyboards in hid-apple with the modern Magic Keyboard Fn-key
table, and rewords the Fn-key-disabled log message in
apple_input_configured().

> diff --git a/drivers/hid/hid-apple.c b/drivers/hid/hid-apple.c
> index a1e4372d904df..a4a635291d11f 100644
> --- a/drivers/hid/hid-apple.c
> +++ b/drivers/hid/hid-apple.c

[ ... ]

> @@ -772,7 +782,7 @@ static int apple_input_configured(struct hid_device *=
hdev,
>  	struct apple_sc *asc =3D hid_get_drvdata(hdev);
> =20
>  	if (((asc->quirks & APPLE_HAS_FN) && !asc->fn_found) || apple_is_omoton=
_kb066(hdev)) {
> -		hid_info(hdev, "Fn key not found (Apple Wireless Keyboard clone?), dis=
abling Fn key handling\n");
> +		hid_info(hdev, "Disabling function quirk for device without function k=
ey\n");
>  		asc->quirks &=3D ~APPLE_HAS_FN;
>  	}

[Severity: Low]
Why is this hid_info() message being changed here?  The commit message
doesn't mention or explain the rewording.

The same check also matches apple_is_omoton_kb066(hdev), which per
221cea1003d8 ("HID: apple: disable Fn key handling on the Omoton KB066")
has a physical Fn key handled in firmware rather than lacking one, so
"device without function key" is misleading for that keyboard and drops
the clone hint.

[ ... ]

> @@ -1251,6 +1261,9 @@ static const struct hid_device_id apple_devices[] =
=3D {
>  		.driver_data =3D APPLE_HAS_FN | APPLE_ISO_TILDE_QUIRK },
>  	{ HID_USB_DEVICE(USB_VENDOR_ID_APPLE, USB_DEVICE_ID_APPLE_TOUCHBAR_BACK=
LIGHT),
>  		.driver_data =3D APPLE_MAGIC_BACKLIGHT },
> +	{ HID_DEVICE(BUS_HOST, HID_GROUP_APPLE_DOCKCHANNEL,
> +		     HID_ANY_ID, HID_ANY_ID),
> +		.driver_data =3D APPLE_HAS_FN | APPLE_ISO_TILDE_QUIRK },
> =20
>  	{ }
>  };

[Severity: Medium]
Will attaching a HID-BPF rdesc_fixup program permanently unbind hid-apple
from DockChannel keyboards?

When a HID-BPF program modifies the report descriptor, hid_bpf_reconnect()
triggers device_reprobe() and __hid_device_probe() resets hdev->group
before matching the driver:

drivers/hid/hid-core.c:__hid_device_probe() {
    ...
		if (original_rdesc !=3D hdev->bpf_rdesc) {
			hdev->group =3D 0;
			hid_set_group(hdev);
		}
	}

	if (!hid_check_device_match(hdev, hdrv, &id))
		return -ENODEV;
    ...
}

hid_set_group() calls hid_scan_report(), which resets hdev->group to
HID_GROUP_GENERIC because it cannot reconstruct transport-assigned vendor
groups like HID_GROUP_APPLE_DOCKCHANNEL.  hid_check_device_match() then
rejects hid-apple with -ENODEV, falling back to hid-generic.

The keyboard then loses Fn-key translation and ISO tilde handling, and
detaching the HID-BPF program re-runs hid_scan_report(), leaving
hdev->group stuck at HID_GROUP_GENERIC until the DockChannel device is
re-probed or the system reboots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-apple-m=
tp-keyboard-v6-0-5981a5a9700d@gmail.com?part=3D5
