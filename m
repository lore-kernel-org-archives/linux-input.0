Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926876;
	b=hyM7FAZxe7SSzfNB9lmQ++Hq6YRIqjf0d97IFwgDGGL8auUwLQ+w6z+5t/KVWQvlX3UJ
	 n5H19s4lirS3m85gnvorAJNic8TqPtFHIJ12QzLl9F20hRMuUt/eyck2oBWI35zbZrtIt
	 p6T+dmp6J9IFzuBYR99KL9/qZj39DcBK5UKOJeqagd0snxmksoj7M3rCNl8uDETZXS9w/
	 eiAKuAgyzVzB/+TkcPmo2jwTwKbV8S+IIEalHpvHn2CqqEkdlKYi4l3WPlgOCOxLAMAtx
	 XP1d9YB/XCT2OooJ5hKKr6GSHyKPOImwpWfu95rLkQbJ87szCJKILC3VDXwa5CouqUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926876;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=36NI5mzbucq4MkJKwqK7gbNIJHry4sQQ8pf6421ayfs=;
	b=uJ+5EC8oWcUB7XjpDX2y3+QKc/BYF6QKao+s6adZ1K86TLmHpca1ME6RHEST6CqysJ+y
	 qKTMETf3Uo2jZV9n9Uzo4orS/fpvIpcIAuoEz7LknLwxot/5rHAsKR0ntyckbNo6B7SDm
	 SWoEmYkf70PMkq7C7XsnnLxnCFeUazD2Lkf+V3r5HntKkeBjtPGDNZetAZ4T7/VgWS2F6
	 aC0gKFLyf2q7MoyChJvS+0wNGAdwe1vAR/sHH5dlvMPldgKPu0/5KWUNJIz64RCGUcpWZ
	 2pBAAWLiiWTRYDk/NNWcAzmMOgRJYzVEhWnpjWR6vjohZ5lojn6I6kf8zBnAZigICFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LaPLOgm/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E9E606A330
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaPLOgm/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9ADF1F0092B;
	Thu, 10 Dec 2026 18:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926876;
	bh=36NI5mzbucq4MkJKwqK7gbNIJHry4sQQ8pf6421ayfs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LaPLOgm/QZg954M/oqiPE0SIplEtFIzCpdFhxpgXkN1lRhQFLcDxv93MGuG8H6Ldv
	 iSR55d+2QKOctundv1mGmg9QwTebtOf0rU4WJzWElQTQgBSi03yc5yIXC6woK1kVHG
	 S5JjOd2IOntiwze70sTujPohuupQ8VgeWlRysQs2TxTvHyk968/hRg+MsS8oq3RCQt
	 BPrDmCmOSLOHTLooFqhXrSBqZ/MGX04cNAobP5u2IicNVSTl86Get63eFAPEaq2KqE
	 29Mi2sCbKLc/MXouT3qCpm08x6tsFkpT/qPpQCvuUJClGrF550D4w+z2QFoDysb4oZ
	 kBiyN0mCrmd/w==
Message-ID: <sashiko-outbox-261832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 17/19] HID: asus: document ROG Ally sysfs attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210175858.68422-18-denis.benato@linux.dev>
References: <20261210175858.68422-1-denis.benato@linux.dev>
 <20261210175858.68422-18-denis.benato@linux.dev>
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
Date: Thu, 10 Dec 2026 18:21:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: asus: ABI docs omit calibration sysfs group capability
  check
--

commit 8015fb3c1758396c35815373442948945b8b0221
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: document ROG Ally sysfs attributes

This commit documents the ROG Ally and ROG Ally X gamepad configuration
sysfs attributes in Documentation/ABI/testing/sysfs-driver-hid-asus.

> diff --git a/Documentation/ABI/testing/sysfs-driver-hid-asus b/Documentat=
ion/ABI/testing/sysfs-driver-hid-asus
> index 30e0d17d4cecc..8a11a4b1944aa 100644
> --- a/Documentation/ABI/testing/sysfs-driver-hid-asus
> +++ b/Documentation/ABI/testing/sysfs-driver-hid-asus
> @@ -93,3 +93,399 @@ Description:

[ ... ]

> +What:		/sys/bus/hid/drivers/asus/<dev>/left_joystick_axis/inner_threshold
> +		/sys/bus/hid/drivers/asus/<dev>/right_joystick_axis/inner_threshold
> +Date:		October 2026
> +Contact:	linux-input@vger.kernel.org
> +Description:
> +		Size of the inner dead zone of the joystick, in percent
> +		of the axis range. The default is 10.
> +
> +		The files are created on the configuration interface of
> +		a bound ASUS ROG Ally or ROG Ally X controller. Reading
> +		and writing return -EOPNOTSUPP when the controller does
> +		not report user calibration support.

[Severity: Low]
Should this entry (and the other eleven joystick and trigger calibration
entries) note that these sysfs groups are only created when the controller
reports at least one calibration capability?

In drivers/hid/hid-asus.c, ally_prefs_setup() skips creating
ally_cal_attr_groups (left_joystick_axis, right_joystick_axis,
left_trigger, and right_trigger) unless at least one of user_cal_support,
anti_deadzone_support, or resp_curve_support is set.

When a controller reports none of those capabilities, none of these
directories or files exist (returning -ENOENT) rather than existing and
returning -EOPNOTSUPP as documented here.  Documenting this creation
condition, as done for the turbo attributes below, would match the driver
behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210175858.6842=
2-1-denis.benato@linux.dev?part=3D17
