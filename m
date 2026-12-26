Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246602;
	b=PERz7mVuZYYsL8gMSJ67X0dZbSi9OJ7i6sB4Vrsm2mJvSwhC0FwU8O2K8mn4Ta+AIRxJ
	 AO1V6j+u/S1HNyBLy8hGR4l98d85QQjJLRniKqM91oWsLnxMQk4/1s0uG9cOT/Tzl3kof
	 ngYVwxWywrpCXKDCCq3h66D8+CoIjVoWayULnhiQHNWd8bLXdbbPNlsTI5em5CU/UX0eO
	 hPg0a92GgOS4ks8GHJQP+Nz2oU0CRjjNdkntNKeZubQa75vWxdoekePW4YzUIBh2h3ukB
	 0JBaCGBnSQCqL1SeRqIzJoW9JI0PvYKaxctyuTQocDiH4E5PLi+LLvD+UrvTl8R8QFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246602;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=kwYSN+2kRSdSFWs5/sHiG2aRd5p9n8IVwm70KfoUPZs=;
	b=zP+Joz6JNnpsbsvR4wEJL41g6ofjTggPQ+UHTWNYy2Oh1xksDKPEgl2sPWRwxiRb2tdp
	 TqMbikHnA9lMMjkKUz14hB88uIuI0vtSPiyskPmo092gOF82ReqfApLwYIjOrM/Q98wQm
	 tx4IdHuPQhuyKE0/CxJn3xmJ5b+C+5wGcG1uJXS1rg0DZaxKX4/fIcttWTyjI0gXT8vdo
	 FMxkRe6y1Rc8mleYG2l+wUuyNUUQ69ktA3PmsyijgXPCaQabqiPKCFZK1YLngJ5qLVtFt
	 ZwlmAgzazkNVez6t9I6fuEmg+mGpf9yL22Mp9SaNd2MjFNFdBVpUn+O1hhYGnAcaQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=d2cL3c5E;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D745F606A324
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 00:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D745F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=d2cL3c5E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798246600; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=kwYSN+2kRSdSFWs5/sHiG2aRd5p9n8IVwm70KfoUPZs=;
 b=d2cL3c5E/t3pALUyVp3h4afGj1OmPk2RzXpiFf8cAU8OAQ9/OiATLhR4kThnmczvQyfEg
 h/x4w3PF/4i7YDXl7gx4RPXKVn3h8uGShNEmWbfdo1o+vhyVQJ0y2mXbywD4aJmlSwIpJS1
 eufE44+ZCfnjR2Dv9szN4E1CnFbHAQWVhtAGs1zw3mfW/XyJyNCl/DUZXBHWAQIfoVhvD24
 5VXMnwsJfnldU5dMjOJVaM/T+pldG8jNlvbjURZqIwK1DADSDms8yDKEwPWUPJlSw0CwGOx
 19QOZAE3hTQvy6QKoQZ3JV8w+yOomgx39ovAWBHuWub55uxQxblKlOtviQ7A==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xhG5I-AIkwcC8pU4M-JgVg;
	Sat, 26 Dec 2026 00:56:32 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 21:56:28 -0300
Message-Id: <DNU97QCOW09C.3BNNTY7A6SD21@schn.dev>
Cc: <jikos@kernel.org>, <bentiss@kernel.org>, <linux-input@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] HID: hp: Report mic mute button on HyperX Cloud III
 Wireless
From: "Sofia Schneider" <sofia@schn.dev>
To: "Brian Mak" <brian@bmak.me>, "Ahmet Eray Karadag" <eraykrdg1@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261225023726.105514-2-eraykrdg1@gmail.com>
 <DNTRTNI4VCVK.WZ6O03KDBTRK@schn.dev>
 <CAHxJ8O9=Aiap7tGk_+iowNPwRYZzxD4v0Jxtvegk1Q1JaSTkow@mail.gmail.com>
 <9c507c75-a912-4028-9aaa-0731e833b0aa@bmak.me>
In-Reply-To: <9c507c75-a912-4028-9aaa-0731e833b0aa@bmak.me>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540skc-_IIGZ4
X-smtpcorp-track: uGD69Y1gaGJV.-kwSFTs1CLDy._mZVHgIe7rL

On Fri Dec 25, 2026 at 8:17 PM -03, Brian Mak wrote:
> On Fri, Dec 25, 2026 at 05:02:28PM +0300, Ahmet Eray Karadag wrote:
>> Maybe the button should update the ALSA switch instead of sending a key.
>> hid-hp could report SW_MUTE_DEVICE, and a snd-usb-audio quirk could list=
en
>> for it, update "Mic Capture Switch" and notify userspace. mixer_quirks.c
>> already has both parts: snd_dualsense_ih_event() listens for switch even=
ts
>> from a HID driver, and snd_usb_soundblaster_remote_complete() notifies t=
he
>> mute control when the button on the remote is pressed.

SW_MUTE_DEVICE is currently only used by the Wacom driver for disabling
touch input from the device, so using it in this context could confuse
userspace tools into treating the input device as disabled. Continuing
with this approach will require sign-off from the input/HID and ALSA
maintainers, since it's a non-trivial cross-subsystem change.

> I don't have access to my main setup currently, as I'm away from home,
> but from what I remember about KDE, if one of the mics get unmuted,
> while the global mute is active, it will turn off global mute too, which
> will impact other mics.
>
> Your commit message also states "The headset unmutes when it is powered
> off and the dongle reports that as well". This would mean that turning
> off the headset can have the unintended side effect of turning off
> global mute in KDE. Imagine a scenario where you're globally muted while
> you're sitting in a call, using another headset, and you left your
> Hyper-X headset turned on from earlier. After the auto-shutoff kicks in,
> you will end up unintentionally unmuted, which can lead to some pretty
> embarrassing events...

Brian's claim is accurate: checking the plasma-pa source code confirms
that `AudioShortcutsService::handleSourceDataChanged()` disables global
mute (unmuting every microphone) when global mute is active and one of
them is unmuted. The scenario described involving auto-unmute on
poweroff is also accurate.

Best regards,
Sofia
