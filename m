Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798445333;
	b=jJrSCeZBCumPLdBkgMfoiPpLFSpOPVWsURbwILN4mGdzIm3enel3vEabdzPCAeIb2hKM
	 12RHY5mWcxqQsyRQmsZ8iO45lPJ83WndvtoRvnAkmnxz551lYWWRXfovgghq8vCYHE+Ly
	 cVRyarXo+D6n4rDxXMzNZPwy8zLBjUACHUC3OctnvaFka0Lnd4AP7TO1eYAD5EmzUE3UL
	 2wPGPAiWf7GiiyvI4aCWpgSIhoMT+63a/38rj+Cmhf05yXGD4IAvdM5LNrBnIXROeHKHA
	 5lXSuOIVLV9nIWiG5AbWzEpgxhp1zK0XixVaHK8E1J0ZJyP9hSh9CKpu5ZHLsRheByA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=QoPppVaBmifNimAiMOuP+G3Ym30LPdca6ySK1ZEF3Sw=;
	b=lwgzMy3BUUitcZKZYEqp2n8aB73wHKtHPZuqHoiy3+L8tZRdhtDBQcQvuvZnmto7btTS
	 +KhL9FWFQOjEllqA6eame3m7HhngfTK2T4Ueiw5t+uVKbvsz4igY0htZksE7QWIvH62+v
	 mwZLpcZkajabhHU3EJHPVrj44oLlHLxozJLlBxmFiN83vPowyZXrI6SjTigRyzIx6wzh2
	 EWXlQgavxnAkPwjzM2BDdiRIcxDfOd8SjV/YXFiHA/59/e0fqpWJxhL7kQHaJeKeoxLFF
	 YOVKjqsit+d1/6Fo6ahict4GNCCHczASktgf4B57y/FeqbH6GoNAvvCnHu+fjCa3Ytg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hbx/bijW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 281DD606A31F
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 08:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 281DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hbx/bijW
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ffcf1681so6615609c88.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 00:08:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798445332; cv=none;
        d=google.com; s=arc-20260327;
        b=bnyKqx9vdPWhHuagmnh2A49D99qdTHtl9peRG9twTG3sYRPwcV+nJ26Ss22gjMbrza
         GdagcSmb+hlhoIlw65uc3VYdc81F+xGYwLaVjjkgPty7pZJRW8nzhj0TqVAf6FSomKqZ
         8Hhx4od1xWcTH94ZVX6Rs/AKEv83CMz8EiIkwgauXN50rMR6AscTNCK0rEyV46XI37rv
         l/5Z0LwytAtI09vtcjqp+OSmVPC2NjQu2fEmt8d43oms2SogOFvXSSoueXovXKo44fgC
         wawos2wwA8Uh/ToMlqgerGhlw/XjlHBnDNtY6vFjwM71pOVxeKDu8vyN5dW3NiVm0HOn
         LtSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=QoPppVaBmifNimAiMOuP+G3Ym30LPdca6ySK1ZEF3Sw=;
        fh=6SojDNOdUsx8BldkslaKZXO6doGA9uxt0tQnHsnNuOY=;
        b=Mx/QcfNeSu7Znpt+15q1/9KkDqM2Q4dzhOxRmxuZkIPL7qtwRXHC2uWILIiKjPGKHk
         pSGhGhcvuHIBgOvCNOWTMVzGp6+iAj7lETNdMULhtx414izZohZC6/3KYRh5igkbV0Ge
         40jQmhVW9fduX2fpnpPWnMoHG3CsnMq9OdV2ZpC/TPLybndHJUVcSYiGy309MFRfMsAo
         mSXFOkd9Kg8CGfWnBi2lay2CztEBXa157zRJTP6uHqDxIURYm7s94ACGYS9jUVJR9gBX
         CIuQ9GI42BUNiUtC8tuMeKoaMIx010Rxo5wk47wXj0hM6Y0xV7vEQDcd+7JraehmsX/X
         4YxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445332; x=1799050132; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QoPppVaBmifNimAiMOuP+G3Ym30LPdca6ySK1ZEF3Sw=;
        b=Hbx/bijWW2OwGJt8CKmqrJM9qRg6eXeBICIU+qlk8DJstg8J1QD8gRcsmXPiXmbVIV
         Bx+cQ7SznCQrlv06UrPcKIsy7X+DdU2E06jVgAWWT4k2iqYp1J1fYiogY0jP6WAk1u2A
         IRDfId8EEjmllx3NbGxz+cgSIClLRCxfkb+cp9v1IX7ZchWM5wHJ7+c+eOLgfatmufmm
         1OBS10LSMCCbnk3YGWtWd6S72bLQFaVpWcNrYGqHBdwW/btrjgUO3jA4PYIoN3AQPnKL
         WkkvJIqLTAc2gYCk5Paa9ETUYztmDtYWCrPnqQR5Zg+ClepwfOlM5VM9p0nTay1uvfQ7
         rX/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445332; x=1799050132;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QoPppVaBmifNimAiMOuP+G3Ym30LPdca6ySK1ZEF3Sw=;
        b=lvtIQlC2ppqpKfbDvAVQEccxYwJdeeq7Fw6cWeMVqXOboGs+Dz+cIjjbrzHR88PXiY
         wz2FP9d7HGukBf3X4lxr1jR9sNr6QcjSl8h5xtTAdbqq5BMF0YSqRfBcxi5O5nZis9Qv
         Gp61YQtg30HnY0MDnGKljlC/6eNnVnIiEmGM1EKba2BqJLyF9/6hlasTxVbvI7I+kANK
         EPvrIYC8TFfqBCwIjZwhOFfskDrDZGFHf4mbpG8Tgu3gCva4k7sGF5e4OOZVr7oIOlRM
         vcMW24OVIKInpug/dDIoOEbJGJFBzBTymZX51tMYdbIf5gQosjZdApktbNVeOb685K+s
         h81A==
X-Gm-Message-State: AB4q+uF7JT4RQVs44m26uNuMKon8Qvv5qpgzxPG9+0ZhdMyvhtZ3Jjzg
	NSb06quzWRjcgkDdToZw6Y/3/lSIlA/QY8siZbNo4Zv+amzIGJV7fJSJwn9MKjdGhXqReDNTkql
	QNhq7F+zRZXFpVl9b+AAKQzkKFnDAn4+oRQ==
X-Gm-Gg: AZFdTZe6njJON0rGAkKgiVPAjxdj9hurBGC97F7kYqCbBYOpXKo+yq2BiK7a+XaOBzA
	qA4++J8k3vp236sE8abhEg2/fqKrDEkUvsb95Co5YiDERn+jW5XjGYdtfTd4rPIwmxpNCTcvrLc
	DCcXqAVCEuwxwudJxFlNrq3AMQy9+SsH5mmUhqRJtHXnZJdTFbpDrhd9pYxv+ZvnhW5Omn1Om93
	gbPpol7zNJh1Ce6pUSjz/Hw+hD30d2CF+hkP8P4vZubvI8RTrRTtPR88GZEmge0bxSuWEoq7ud9
	r+Z7M974Apq+M+U5SVGY0Y6E49u9gRjk740Q6uviwjH6Y89GLYzpUCvlE0jBOtFgLQVskQ66FIS
	CDQVDQtvkFkVedKpnqFsNXvBYWkEF9xiUBjR9vvOh2S52GMclIlBJoT1BxtFx4NNPpTzds0UE9b
	4qrqbE2WmWDxq4hw0pDrMBKCeLKkfsd2xUjQ5i2As=
X-Received: by 2002:a05:701a:cc58:10b0:1b5:6e71:3f0b with SMTP id
 a92af1059eb24-1c9b8f0d488mr17631017c88.18.1798445332152; Mon, 28 Dec 2026
 00:08:52 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 02:08:50 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 01:52:35 -0600
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: any0x07@gmail.com
Date: Mon, 28 Dec 2026 02:08:50 -0600
X-Gm-Features: Aa3M54otkbujFJu3vEzPb73duaV4mFXuP94yqfshAe-UC7uyTwt_1H2SgRdtJwU
Message-ID: <CAKgYe9Zpb3j8nOO3aSNAakbhLSfT2mRYuXX3_AuvQmZ9mkv42Q@mail.gmail.com>
Subject: [RFC] HID: multitouch: BLTP7853 palm confidence on Xiaomi Book Pro 14
To: jikos@kernel.org, bentiss@kernel.org
Cc: linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jiri and Benjamin,

I'm working on palm rejection for the Xiaomi Book Pro 14 (2026),
whose BLTP7853 I2C HID touchpad reports vendor/product 347d:7853.

On Arch Linux (7.3.11-zen1-2-zen), a palm resting on the touchpad
can interfere with finger movement. The device provides per-contact
HID_DG_CONFIDENCE. In the same report, a palm and a finger can both
have pressure 82, but their Confidence values are 0 and 1,
respectively. Pressure thresholds alone cannot distinguish them.

Commit 9ffccb691adb ("HID: multitouch: Add quirk for HONOR
GLO-GXXX touchpad") already matches this device ID to MT_CLS_VTL.
My proposed fix enables the existing MT_QUIRK_CONFIDENCE behavior
only for the Xiaomi Book Pro 14's touchpad application, guarded by
BUS_I2C, the device ID, and DMI vendor/product matches. It leaves
the VTL input-mode workaround and other devices unchanged.

The project contains the patch, report descriptor, and replay
tests:
https://github.com/Any0x79/mipalm/tree/abb1ef4f066fbfc76b960a6554c6950c1b7c4478

The project documents verification on the Xiaomi machine and
QEMU/UHID/libinput replay with matching and nonmatching DMI.
I have not tested an actual Honor machine. A rebased draft against
the HID for-next tree (2bab49aaaa1c) applies cleanly and passes
checkpatch.pl --strict; a full build and replay of that revision
are still pending.

Would you prefer the DMI-scoped approach within the existing VTL
class, or a separate per-device quirk? I would appreciate guidance
on the preferred implementation before submitting a formal patch.

I used ChatGPT to help review the shared device ID, rebase the
proposed change, run the style check, and draft this message.

Thanks,
Any0x79
