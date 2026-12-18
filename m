Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604276;
	b=KH545lGoiPC+KkCfkT0Ox7T7+ReTI7B5RoVYKxbumXL2gLdjnI5nAyh95/nrgkbVmssQ
	 98dcBlK2x4v1m5nuL7TztDriyFJFvPX7CzEMooLtHSEcyQSlaS5+8eMOQKkGIxMess5D9
	 PKhHDWUqqVvn2TQGYLqtA2/kgh9N/xHzKfNAw0lWmqmPR8QShw+kRGXpyHBcyJh1N/UQN
	 /ZBA6lnFheOQ4h7kKElT+ZVMiAsKsdKlN4oYXMPWNvH7TduImWCSNXNNFgE9MJyJ//2L+
	 ObokWvgcBJ0hPRABrg0jqyNB+7ox21VGfuQSDiKGhjgLtyZXKwcc/1E5+R3YFfK1Hkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kz1s+0JyazSmCwuOiAaxqZ++Zjv89NQYySC+DNyMO+I=;
	b=jLBvof2tZlZn8pPG95Lmm3l8lhPtMUReddVGJhvr613Q39wVZTgvo5hXp4a4cav44Joa
	 ecjasDeEmllbjsbAnk0Z+7lqTSminLD+4XJd5l4GEryfZ60Yl3uqTT/65NwrLeQkffvSp
	 BdveuRNg3E/zl/HjwtxikusnkSctHWxPf4E3VRLVYOJc0460EiU9/8gzJJk8TF9J02wlt
	 KnNTbgwoieSCTjAG8x2KhjYx09FWk1NU9ZQV0mk5iC5SFDzCXjRx8bQ6n/ceT8TF1w/tR
	 eICSsreYlGGRnyC4h7X0Y/SwH6hWyJo8FMCv5UA30xo1O4x4mpJZ6A86TUl2E/Cvr0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpwtbkAr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D307606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpwtbkAr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B3A71F000DB;
	Fri, 18 Dec 2026 14:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604276;
	bh=kz1s+0JyazSmCwuOiAaxqZ++Zjv89NQYySC+DNyMO+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PpwtbkArcLCPE36VSa3EE6zXPRpjMyTamMy+02J+QTQ02C2Hcv2x3es0tMxKOepYZ
	 hd7x+nHFLLSV1L6vvyze6SPg44Ua7fI7rnECnNxHGtZu+ezaJ8cE23WrGvHMblfKAk
	 v0Q3zP3V3fnPKEZBqhdGjsLXWOIZlYTW1a8nXkj+X1lYfMmhr/cKYNrXLtUrTHh1L4
	 tOVoNNjWaokWfrY20lxTKTd6tJX+mmi9ayflIWgXcUIEVwbgSaoIqXP7c9iTKfgG8N
	 1yWEXp5vLin5ihvexW3FNS5E/v+rgum9dwtSoo7TJJArlOVA26fWQmLjvZ5yuUC79l
	 fa5Zjo6IGMLRA==
Message-ID: <sashiko-outbox-277937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 04/20] HID: asus: add support for ROG Ally handhelds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-5-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-5-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:31:15 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: asus: ignored hid_asus_ally_raw_event() return
  duplicates vendor keys
- [Medium] HID: asus: undeclared feature report fallback bypassed by
  callers
- [Low] HID: asus: unhandled cad_state 5 in handle_ctrl_alt_del() and
  dead branch
- [Low] HID: asus: ally_alloc_cmd() conflates invalid report size with
  -ENOMEM
- [Low] HID: asus: commit message omits Ctrl+Alt+Del rewrite and resume
  work
--

commit ac19f7b33517f4131231b143150fc03eee8d756a
Author: Denis Benato <denis.benato@linux.dev>

> HID: asus: add support for ROG Ally handhelds
>
> Implement the core functionality for ASUS handhelds:
> - initialise the device to a "ready" state
> - implement Ally X input mapping
> - emit separate press and release events for the AC button long press
>
> Each interface keeps its own state and reports on its own evdev.
>
> In order to properly implement the ROG ally core code new
> synchronization must be added to avoid interleaving commands:
> do so while also modernizing older code such as
> asus_start_multitouch().
>
> Signed-off-by: Khamunetri Clark <khamunetriclark@gmail.com>
> Signed-off-by: Denis Benato <denis.benato@linux.dev>
> Signed-off-by: Matthew Schwartz <matthew.schwartz@linux.dev>
> Co-developed-by: Luke Jones <luke@ljones.dev>
> Signed-off-by: Luke Jones <luke@ljones.dev>
> Signed-off-by: Jonathan LoBue <jlobue10@gmail.com>

[Severity: Low]
Should the commit message mention the other userspace-visible changes
introduced here?  The patch also rewrites 5-step Ctrl+Alt+Del keyboard
reports into F20 in handle_ctrl_alt_del(), and schedules a 500 ms delayed
work item in asus_resume() to force-release vendor keys on resume via
ally_resume_work_fn().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 9d47b2aca5d65..0bafb9e6151df 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -220,19 +288,39 @@ static size_t asus_report_len(struct hid_device *hd=
ev, u8 report_id)

[ ... ]

>  	hw_len =3D asus_report_len(hdev, buf[0]);
> =20
> -	/* The payload (including the report ID) must fit the device report. */
> -	if (!hw_len || buf_size > hw_len)
> +	/*
> +	 * The payload (including the report ID) must fit the device report.
> +	 * Devices that do not declare a feature report for the ID (e.g. the
> +	 * T90CHI dock declares 0x5a only as an input report) accept the
> +	 * transfer anyway: fall back to the requested size for them.
> +	 */
> +	if (hw_len && buf_size > hw_len)
>  		return -EINVAL;
> +	if (!hw_len)
> +		hw_len =3D buf_size;

[ ... ]

> @@ -274,16 +372,23 @@ static int asus_kbd_set_report(struct hid_device *h=
dev, const u8 *buf, size_t bu

[ ... ]

> -static int asus_kbd_get_report(struct hid_device *hdev, u8 report_id,
> -			       u8 *buf, size_t buf_size)
> +static int asus_kbd_get_report_locked(struct hid_device *hdev, u8 report=
_id,
> +				      u8 *buf, size_t buf_size)
>  {
>  	size_t hw_len =3D asus_report_len(hdev, report_id);
>  	int ret;
> =20
> +	lockdep_assert_held(asus_cmd_lock(hdev));
> +
> +	/* No declared feature report: read the requested size, as before. */
>  	if (!hw_len)
> -		return -EINVAL;
> +		hw_len =3D buf_size;

[Severity: Medium]
Can devices without a declared feature report for 0x5a actually reach
this fallback?

asus_kbd_init() still returns -EINVAL when !hw_len, and
asus_kbd_get_functions() returns -EINVAL when hw_len < 7, before calling
asus_kbd_set_report_locked() or asus_kbd_get_report_locked().  Devices
like the T90CHI dock (where asus_has_report_id() matches the input
report) therefore still fail handshake initialization and capability
queries, and the !hw_len fallback in asus_kbd_get_report_locked() is
unreachable.

This behavior change to the shared report helpers is also not mentioned
in the commit message.

[ ... ]

> @@ -360,12 +469,745 @@ static const struct asus_touchpad_info medion_e123=
9t_tp =3D {

[ ... ]

> +	case 4:
> +		if (data[HID_INPUT_MODIFIER_OFFSET] =3D=3D 0x00 &&
> +		    data[HID_INPUT_RESERVED_OFFSET] =3D=3D 0x00 &&
> +		    data[HID_INPUT_KEY_OFFSET] =3D=3D HID_INPUT_KEY_DELETE) {
> +			intf->cad_state =3D 5;
> +			data[HID_INPUT_KEY_OFFSET] =3D 0x00;
> +			return true;
> +		}
> +		break;
> +	}
> +	intf->cad_state =3D 0;
> +	return false;
> +}

[Severity: Low]
Why does case 4 set intf->cad_state to 5 when the switch only handles
states 0 through 4?

If the trailing idle report is omitted and a new sequence starts within
100 ms, state 5 misses all switch arms and falls through to reset
cad_state without evaluating case 0, letting raw Ctrl+Alt+Del leak
through instead of rewriting it to F20.  Resetting intf->cad_state to 0
in case 4 handles both cases.

Separately, hid_asus_ally_raw_event() wraps handle_ctrl_alt_del() in an
if statement where both branches immediately return false, leaving a dead
conditional.

[ ... ]

> +static u8 *ally_alloc_cmd(struct hid_device *hdev, u8 cmd, const u8 *pay=
load,
> +			  u8 payload_size, size_t *size)
> +{
> +	size_t hw_len =3D asus_report_len(hdev, FEATURE_KBD_REPORT_ID);
> +	u8 *hidbuf;
> +
> +	/*
> +	 * The payload is written after the 4-byte command header:
> +	 * reject one that would spill past the end of the report.
> +	 */
> +	if (hw_len < 4 || payload_size > hw_len - 4)
> +		return NULL;
> +
> +	hidbuf =3D kzalloc(hw_len, GFP_KERNEL);
> +	if (!hidbuf)
> +		return NULL;

[ ... ]

> +	for (int i =3D 0; i < HID_ALLY_READY_MAX_TRIES; i++) {
> +		u8 *buf __free(kfree) =3D ally_alloc_cmd(hdev, CMD_CHECK_READY,
> +						       payload, sizeof(payload),
> +						       &buf_len);
> +		if (!buf)
> +			return -ENOMEM;

[Severity: Low]
Should ally_alloc_cmd() return ERR_PTR(-EINVAL) for a missing or
undersized feature report instead of NULL?

Because it returns NULL for both an invalid descriptor size and a failed
kzalloc(), ally_gamepad_check_ready() reports descriptor errors as
-ENOMEM rather than -EINVAL, unlike asus_kbd_init() and
asus_kbd_get_functions().

[ ... ]

> @@ -677,6 +1520,19 @@ static int asus_raw_event(struct hid_device *hdev,
>  	if (drvdata->quirks & QUIRK_MEDION_E1239T)
>  		return asus_e1239t_event(drvdata, data, size);
> =20
> +	if (drvdata->quirks & QUIRK_ROG_ALLY_XPAD) {
> +		/*
> +		 * Don't return -1 here: hid-core would drop the report before
> +		 * hidraw sees it. The generic gamepad node is suppressed in
> +		 * asus_input_mapping() instead. The RCU read lock keeps the
> +		 * interface alive if this races with asus_remove().
> +		 */
> +		rcu_read_lock();
> +		intf =3D rcu_dereference(drvdata->ally);
> +		hid_asus_ally_raw_event(hdev, intf, data, size);
> +		rcu_read_unlock();
> +	}

[Severity: Medium]
Does discarding the return value of hid_asus_ally_raw_event() cause
every Ally vendor button report to be processed twice?

ally_vendor_keys() reports KEY_PROG1, KEY_F16, KEY_F17, and KEY_F18
directly on intf->input and returns true assuming hid-core will not see
those codes pressed.  Because asus_raw_event() ignores that return value
and returns 0, __hid_input_report() still runs hid_report_raw_event(),
and asus_input_mapping() keeps vendor usages 0x38, 0x93, 0xa6, 0xa7, and
0xa8 mapped into hid-input (unlike HID_ALLY_X_INPUT_REPORT).

Every vendor button press therefore emits duplicate SYN_REPORT and
MSC_SCAN events, can produce a spurious KEY_PROG1 release-then-press on
a direct 0x38-to-0x93 transition, and leaves hid-core field->value[] out
of sync with input_dev->key after ally_release_vendor_keys() runs on
resume.  Suppressing those vendor usages in asus_input_mapping() for
QUIRK_ROG_ALLY_XPAD (as done for HID_ALLY_X_INPUT_REPORT) would keep
hidraw working without double-reporting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D4
