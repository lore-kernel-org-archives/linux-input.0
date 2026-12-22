Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797951366;
	b=ARW7sAKyDyVaAt1704UwpkSmrIhoJzSksR4FxyxLrnOoD7BoSVdJwn4fp5XEo3VAk1So
	 Tvez/8zhUmLkVQLA2wZFxalhSfC0cMZ1KcajRgzZo6IZARSdL5+i2GaNghoWNZjN4/9DC
	 lGMv0I5B4jtJ8vycgCEGTJh8MS3y4zTI8pKVbRjG93mOH9TuYsJ6Xj3sXuHbIYp0+YTEr
	 ull71wSma/qlK7Kksl9Mazo5PZRAiJQ8ckR8WbAyBMklvvAnC3XW3GE/D/Y/WLZNMNN+M
	 QkOJwMTVl0vsYZ/9LpgHzruq4VpmiE4JwWMNjEIj1zhaqRtn6VEtx0+f60IQTFmQWgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=0ay9+6LsRepNHDIezdaHVOI75A1NoNStHunSzOzCdfE=;
	b=V7xUt9qVcB1CskS9D4OGh3LLEQ4uMoMcg3UgEjw1LfnO9PYC91CuYlr3T5rfpLDeZd5z
	 aL8AgLql7KIwrzyq+fMGBgOVxf2YKBYhUv4DruPE5d2VtT/WqkByJ7Ek9oaBDR55CFJNk
	 L65etbiboJOE0gmoz/awxxt2s4KXj8xdPHpJhj8XnlhulfkOtJZD6dZpMewKZBNDE68dh
	 nnvZNXeIdWuJuPz5UZ2Ci2lYbl0eimrb9jw7YO1yctZ7ybLne9jpc1n0AW7tGm+k/5aIW
	 k0FzuFaCkrjX9w5FLKl0/T7Pf/FHdLo3rFyo3qDQSQPbAoZligxr7kmVKRleUQbHNjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqzHzqWl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210DD606A333
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 14:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210DD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqzHzqWl
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ca0025c1so153610766b.0
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 06:56:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797951363; cv=none;
        d=google.com; s=arc-20260327;
        b=JhdH2rcJHOTOu+oh3gUBeZM2ZaSO5Zvd163KvtnjSLubECrxssFlEcLT95LkeyjNyi
         YQhpy9XweLMx0CDPcxqqIGSSlBeqdCqAPPsCG4FOmvuPqmhm82Qpbdg8CpraovsEywHM
         TsRHmtG7QF7tz+h2eK/vh/fooUsxVSq9rvC1VV7i3zSHztyuqxahz4l4mzr7Pw+9ns8I
         kuq8dPGwUAteUFuClmKCpfy4QArMoA6sGWEU2E+WAnFi5pGJA1BHt5T2eVzJt+6R8+pX
         rB95wHXH73O2lryaMS1gRz1gCg6CgzOxspLqFiK7mrA4jz1FwY3YWSh+hJqio+6BmjMi
         My7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=0ay9+6LsRepNHDIezdaHVOI75A1NoNStHunSzOzCdfE=;
        fh=Qa1TB/VCbmkyWx0Rz9vo4c0x4/c0MRj4HcSR7fdQRZE=;
        b=E+nvXV/UR93k1B2nQ/DTeTG9yAdOsa1hCHwoxBpzWqWgt+siPuOBjigDQnmQsnH7QG
         +hwOT+oJE2vKklFTSEgoBi/MC6JAYFioo2z3dsPoh34qSvIulVipItx7r83PKe2QrU2Z
         0sqJ1G9RHg3Nq7JFPCfAjbwRS9KzqaYtPhUoCWpxOTnoN2QaGC42OeOT51/ndeNAnt8k
         n9kHIYbjGz2VBCHxIv7hxlHyUspp61XgoaQhe1FLYAL3TPoaL/SAJdVogsshdXD72bcJ
         2QZvByHw8RutTdZsC+h/FaAi3AJFAN4nmUMuHlb+77WkKe6AZJRWoFei9Bjxbq9n5fEf
         es/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951363; x=1798556163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ay9+6LsRepNHDIezdaHVOI75A1NoNStHunSzOzCdfE=;
        b=FqzHzqWljA83a0As7jTMq6nE/ZqgX22R8dTQWprAPV0/zRIIusRCyRqPEXaRHgOTlk
         KdvJ53EEoEvH2hRHl2PEIULjgvXVUhMfYFsK5IAbRYcCj/HGmfH9OA+6tVHs3qOF6QUN
         vzDikA+9U/XdoTGKzKbZ4ADpS93z2gCXetInS/UYnjzhr2qwtNA8VrYWydBUnc/i1w1V
         HwAOhBG56+L8zr6L6/jgliMQl72kyapTYfsqRdU+1Fr0VGMJdgQa5ISFspUGwOAv1NLb
         Vie4hR8IELxgb2+eBj0vgxMUcoDxsFzFzC0dFq26vOJVVNQh6yN/8s9+/IKfxqDxDPXY
         Vwtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951363; x=1798556163;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ay9+6LsRepNHDIezdaHVOI75A1NoNStHunSzOzCdfE=;
        b=Iap1Z6NBbfJS3iw7FNsV4lYPARqCQYqh3jjETXlzdcxiZ4PoVJteqa7CH02h0dlcuJ
         zyCN39Lh9ZWXIjG4rguBByj2viCMixCWJ562uS/I7MjQ5SrdEyDZA5aO0WEP2NH+/WJX
         27u/aKpFs+ous3hK+XruRir1oNKGAc/uC3jYEb3l0EJ07txRx3RRInzX+otv5IiEGkTZ
         jRzuus1HRTgudCCLNY82MJ36Gzgsb4bKHnhpqeNMayzuWyDjc+Oi7KH4nAuiV12JM/H3
         Flz2ReEqdu5BHO5J0iuxANFp98e0pZHZ3YxxzWE8Sh2IiZHO53+1rH9WaeVP6DVN2zat
         6YnA==
X-Gm-Message-State: AB4q+uHIIieJccIK17czTDfjBYezlu4EcPIPEtk2+YIFNToFdQgW37BR
	3ba8ayxcSzbCylXgTroA7c+k6KQOW6o4WEyEb7GW6pE9CyR3MZHeSq6QxJSH6aXtznu1rD8tcV1
	Wc5XReb48gaiCEKxI9vE1ImS3rcvk1XbePcPK
X-Gm-Gg: AZFdTZczGuWrjfuC0I/1gH5dytnxWnNu+4Co8Wt3by0191M7uXyj3AbdirZ7kv7objA
	tgkcivI8JytRulaTUzRrdjv3eZiUVNPEHl7fyDXoUrUkkGETlprNAFRxXLkiTlEu+V94N22iJwB
	Xcvvc8PW87uGLqrqMUcNxoHZZxhkDHD53e9Igst+BsOcaC17DEHMkTs0qbILlyMOlWR2W/Xx7Fa
	/HhfZB8djvpGJnxrEQw1iV5tsXevOeyYpS/6ztuIqilGKjW1sHOEdqYLIOaafDS10iM6cLzxuvu
	th3A1QIjZmhYEY+jNwyI9dUHdBjdvik5Zh0mCyOAilNnDWHtfrAQY35IEKyGOCc07S82oXMq79A
	Y0ve2gDpU1nJeoDQr3ZPH4wN4A8jO8Ci6xldFkvF2CKdqB5ftBa9yQltioUk/g4hP3yddPWL329
	tHnJ1Z3biAbwGjzzwyZp21tcln+IxKCP0PXVojlkvC0y1l0kxzTMJiJbr62QF7TsbfbPAC6g==
X-Received: by 2002:a17:907:3e20:b0:c50:4b7a:de71 with SMTP id
 a640c23a62f3a-c59ea819692mr173458166b.28.1797951363329; Tue, 22 Dec 2026
 06:56:03 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 06:56:02 -0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Mat=C4=9Bj_Duchaj?= <matyduchaj@gmail.com>
Date: Tue, 22 Dec 2026 06:56:02 -0800
X-Gm-Features: Aa3M54p0DP1oaDU56g5-PC7vwkINhKg_WOnDPfZkhMe_Ne8oZkdjgam9HWnTj-o
Message-ID: <CA+yWORssgh4=FtPU1jVyEG8C1_-ZBxP3JXOv__=be+BzSXpzUw@mail.gmail.com>
Subject: ThinkPad X12 Detachable Gen 1 (17ef:60fe) folio keyboard backlight
 via HID 0xC4 & non-functional tpacpi::kbd_backlight
To: linux-input@vger.kernel.org, platform-driver-x86@vger.kernel.org
Cc: jikos@kernel.org, bentiss@kernel.org, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com, mpearson-lenovo@squebb.ca, vishnuocv@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

I recently filed Kernel Bugzilla #222426 [1] regarding keyboard backlight
control on the Lenovo ThinkPad X12 Detachable Gen 1 (20UWS07K00, BIOS
R1GET65W 1.40, EC R1GHT40W) with its detachable USB HID folio keyboard
(17ef:60fe, Darfon Thinkpad X12 Detachable Gen 1 Folio case -1).

While checking the archives, I noticed Vishnu Sankar's patch
"[PATCH] HID: lenovo: Add keyboard backlight support for the X13
detachable folio" (Oct 2026), which uses vendor report 0xC4 with max
level 2 and suppresses duplicate KEY_KBDILLUMTOGGLE on Fn+Space.

I verified on real X12 Detachable Gen 1 hardware (kernel 7.0.0-44-generic)
that the exact same HID protocol works on 0003:17EF:60FE.0003 (input1):
  - Feature Report 0xC4 (2 bytes via HIDIOCGFEATURE) reads [0xC4, level]
    where level is 0=3Doff, 1=3Dlow, 2=3Dhigh (HIDIOCSFEATURE times out).
  - Output Report 0x09 [0x09, 0xC4, level] sets the physical backlight.
  - Fn+Space toggles the backlight directly in firmware and emits
    03 10 00 18 (TP_X12_RAW_HOTKEY_FN_SPACE). Every host Output Report
    0x09 write also triggers an immediate 03 10 00 18 echo from the
    firmware.

One important difference compared to the X13 Detachable: on the ThinkPad
X12 Detachable Gen 1, ACPI MLCG still reports keyboard backlight support,
so thinkpad_acpi registers a non-functional
/sys/class/leds/tpacpi::kbd_backlight.
Because upowerd picks the first kbd_backlight LED, thinkpad_acpi also
needs a DMI quirk for "ThinkPad X12 Detachable Gen 1" to skip kbdlight
so userspace binds to the hid-lenovo LED instead.

For reference, I put together a working userspace hidraw bridge and an
RFC 2-patch draft against torvalds/linux (0c2bc7e77f8a) here [2].
I'm happy to test any updated hid-lenovo / thinkpad_acpi patches on this
X12 Detachable Gen 1 hardware.

[1] https://bugzilla.kernel.org/show_bug.cgi?id=3D222426
[2] https://github.com/MatyEjsr/thinkpad-x12-kbd-backlight

Best regards,
Mat=C4=9Bj Duchaj
