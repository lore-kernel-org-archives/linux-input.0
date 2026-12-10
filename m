Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926919;
	b=ZtwZsdJ4dRdCLBkTId75HCk7ZzfOnFpq55B0qx0fWTTf6ww7YQVMNRDVFFuBPvCQMlI/
	 FoSsNjUiwuFLYOb9sxB9S8SX21xhGDIGu2srMLIvyLaqT/4qHqAo4T8Xk9czpruskU4nO
	 61Wk6NWQVX/FNFWqoULIjCrQtexZFLg+1mgni6QAmMDDG4H4nCpfDBYbKr2dEHKVCKgeu
	 kbqhfmxtigTmmmxupr73/Ix6k5mW9QhWBOH6mFPixsImkaoQ+1IuD9sEQWfFsYdu5i6w8
	 rTJHFJGf2tlikXn4LBkD9rIxKeAij/Fc9x+beWpM8kuEz98Fjd+gr5WJ2pyc3s5nnzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926919;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rE5CYLnprTSi9eyAXxuwgnX2Y5YG1H0QYmhhsHUyLP8=;
	b=NseAZ7EuOFIxwlDRBVA1pl33yzMRtREdr5+7XznjOSRxoQaK8IolFLSaL38zL4440yg6
	 Aw/kRNLdFqqkMJrhlSnQrHG/DT8dK3On005UWOkJ7rnwMJLDlT9ItcTjUEVfMvlnmErXq
	 1O5srVppfCHfzNZC1V6j170ppwd0wO6tNYTvFR5d1uuK0U4zv9UpaPK/pyRbG03UBmS6q
	 9mDs9dJHxZhOEyB2izCi1pM5s9Nb9CCyXxKoBCCyMpnzMovtyb1XJ0fOUS1Kk9bBXsSG9
	 2uxiOEjb10MoBp+yP7z52GNjFviUNqDqHKukeTMBmpW2qkY9wttzxq/Y/VSr3HdMK3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRAUzmJ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBBE606A339
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRAUzmJ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9D381F0092B;
	Thu, 10 Dec 2026 18:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926918;
	bh=rE5CYLnprTSi9eyAXxuwgnX2Y5YG1H0QYmhhsHUyLP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dRAUzmJ2hBYtzQltO3xLWl0ODTFD8FXQ9gB/8YtwWH0EwfjTKg/fAvAtd1MJgu9CY
	 3Wnn1P8MISGeQVqvIt3QHumRffNeUOg6SWWmIkPfg8upHZ0QA87caAcncWIv/ZnlaV
	 B3Lkq7RQaz9r8+/isotHZk5pea9KxP6FobS+CuS0KP/6BwgsFjef9o0R8FNcq6EWRB
	 YLITqr8y0oVPRRenpLTXg9GRHESzA3illi+9QgboMLr2b0Vr0Pt1tgLOg81PQN+l8o
	 d4E3RJJY3X9gt5gsyabF/Bj6FCELNn/G7XWeymhidPDNcVkRFbIWAyVJKX/h4OYq9/
	 GbMBb0hGhBg/w==
Message-ID: <sashiko-outbox-261835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 01/19] HID: asus: size feature reports from the HID
 report descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-2-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-2-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:21:57 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: asus: wrong report ID used to size 0x0d read in
  mcu_request_version()
- [Medium] HID: asus: report type mismatch in asus_has_report_id() and
  asus_report_len()
- [Low] HID: asus: buf[0] dereferenced before check in
  asus_kbd_set_report()
- [Low] HID: asus: redundant kzalloc() in asus_kbd_init() and
  asus_kbd_get_functions()
--

commit 266ad3badd382da230bf6b60da629cbda11595e0
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: size feature reports from the HID report descriptor

This commit replaces hardcoded ASUS feature report transfer sizes with
lengths derived from the device's HID report descriptor, adding
asus_report_len() and asus_kbd_get_report() and updating feature report
send and receive paths to use them.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index ec08b3908465f..397ceadff19e8 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

>  static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, s=
ize_t buf_size)
>  {
> +	const size_t hw_len =3D asus_report_len(hdev, buf[0]);
>  	int ret;
> -	struct hid_report *report;
> +
> +	if (!buf || !buf_size)
> +		return -EINVAL;

[Severity: Low]
Does this read buf[0] before checking if (!buf || !buf_size)?

A NULL buf would cause a NULL pointer dereference and a zero buf_size
would read past the buffer before the guard runs, and the compiler can
also eliminate the !buf check as dead code.  Computing hw_len after the
validation check fixes this.

[ ... ]

> @@ -681,19 +766,20 @@ static int asus_kbd_init(struct hid_device *hdev, u=
8 report_id)
>  		return ret;
>  	}
> =20
> -	u8 *readbuf __free(kfree) =3D kzalloc(FEATURE_KBD_REPORT_SIZE, GFP_KERN=
EL);
> +	u8 *readbuf __free(kfree) =3D kzalloc(hw_len, GFP_KERNEL);
>  	if (!readbuf)
>  		return -ENOMEM;
> =20
> -	ret =3D hid_hw_raw_request(hdev, report_id, readbuf,
> -				 FEATURE_KBD_REPORT_SIZE, HID_FEATURE_REPORT,
> -				 HID_REQ_GET_REPORT);
> +	ret =3D asus_kbd_get_report(hdev, report_id, readbuf, hw_len);

[ ... ]

> -	readbuf =3D kzalloc(FEATURE_KBD_REPORT_SIZE, GFP_KERNEL);
> +	u8 *readbuf __free(kfree) =3D kzalloc(hw_len, GFP_KERNEL);
>  	if (!readbuf)
>  		return -ENOMEM;
> =20
> -	ret =3D hid_hw_raw_request(hdev, report_id, readbuf,
> -				 FEATURE_KBD_REPORT_SIZE, HID_FEATURE_REPORT,
> -				 HID_REQ_GET_REPORT);
> +	ret =3D asus_kbd_get_report(hdev, report_id, readbuf, hw_len);

[Severity: Low]
Can asus_kbd_init() and asus_kbd_get_functions() use small stack buffers
instead of kzalloc()?

asus_kbd_get_report() already allocates its own DMA-safe hw_len buffer
and copies min(buf_size, hw_len) bytes into the caller's buffer.  Since
asus_kbd_init() only inspects sizeof(buf) bytes and
asus_kbd_get_functions() only reads readbuf[6], fixed-size stack buffers
(u8 readbuf[sizeof(buf)] and u8 readbuf[7]) would avoid the double heap
allocation and extra -ENOMEM paths.

[ ... ]

> @@ -976,10 +1065,15 @@ static int mcu_parse_version_string(const u8 *resp=
onse, size_t response_size)
> =20
>  static int mcu_request_version(struct hid_device *hdev)
>  {
> -	u8 *response __free(kfree) =3D kzalloc(ROG_ALLY_REPORT_SIZE, GFP_KERNEL=
);
> -	const u8 request[] =3D { 0x5a, 0x05, 0x03, 0x31, 0x00, 0x20 };
> +	size_t hw_len =3D asus_report_len(hdev, FEATURE_KBD_REPORT_ID);
> +	const u8 request[] =3D { FEATURE_KBD_REPORT_ID, 0x05, 0x03, 0x31, 0x00,=
 0x20 };
>  	int ret;
> =20
> +	if (!hw_len)
> +		return -EINVAL;
> +
> +	u8 *response __free(kfree) =3D kzalloc(hw_len, GFP_KERNEL);
> +
>  	if (!response)
>  		return -ENOMEM;
> =20
> @@ -987,17 +1081,16 @@ static int mcu_request_version(struct hid_device *=
hdev)
>  	if (ret < 0)
>  		return ret;
> =20
> -	ret =3D hid_hw_raw_request(hdev, FEATURE_REPORT_ID, response,
> -				ROG_ALLY_REPORT_SIZE, HID_FEATURE_REPORT,
> -				HID_REQ_GET_REPORT);
> +	ret =3D hid_hw_raw_request(hdev, FEATURE_REPORT_ID, response, hw_len,
> +				 HID_FEATURE_REPORT, HID_REQ_GET_REPORT);

[Severity: Medium]
Should mcu_request_version() query the descriptor length for
FEATURE_REPORT_ID (0x0d) instead of FEATURE_KBD_REPORT_ID (0x5a)?

The HID_REQ_GET_REPORT transfer reads FEATURE_REPORT_ID (0x0d) using
hw_len from 0x5a.  If a device declares report 0x0d with a different
length than 0x5a, the transfer uses the wrong length and can break MCU
firmware version validation.

If the ROG Ally does not declare report 0x0d and intentionally reuses
0x5a's length, a comment explaining that quirk and updating the commit
message (which states that mcu_request_version() sizes the 0x0d response
from the descriptor) would resolve the mismatch.

[ ... ]

> @@ -1034,17 +1127,12 @@ static void validate_mcu_fw_version(struct hid_de=
vice *hdev, int idProduct)
> =20
>  static bool asus_has_report_id(struct hid_device *hdev, u16 report_id)
>  {
> -	struct hid_report *report;
> -	int t;
> +	if (report_id >=3D HID_MAX_IDS)
> +		return false;
> =20
> -	for (t =3D HID_INPUT_REPORT; t <=3D HID_FEATURE_REPORT; t++) {
> -		list_for_each_entry(report, &hdev->report_enum[t].report_list, list) {
> -			if (report->id =3D=3D report_id)
> -				return true;
> -		}
> -	}
> -
> -	return false;
> +	return asus_find_report(hdev, HID_INPUT_REPORT, report_id) ||
> +	       asus_find_report(hdev, HID_OUTPUT_REPORT, report_id) ||
> +	       asus_find_report(hdev, HID_FEATURE_REPORT, report_id);
>  }

[Severity: Medium]
Does asus_has_report_id() still match Input and Output reports while
asus_report_len() now requires a HID_FEATURE_REPORT?

All callers of asus_has_report_id() in asus_initialize_reports() and
asus_probe() gate feature-report paths.  On a device that declares
report 0x5a, 0x5d, or 0x5e only as an Input or Output report,
asus_has_report_id() returns true while asus_report_len() returns 0,
causing asus_kbd_init() and asus_kbd_get_functions() to fail with
-EINVAL.

This logs spurious warnings on every probe and reset_resume, breaks
backlight registration, and regresses legacy devices that previously
worked under the fallback to buf_size in commit b41665c64ab0 ("HID:
asus: Do not send feature reports larger than declared").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D1
