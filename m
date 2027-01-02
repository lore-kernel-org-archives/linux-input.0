Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867594;
	b=vN6Sgyh+un9E83GmmQLfm0ynymBdvRl9pPFC4kfJC1LlSf1EaOgRrzIq+KZRROanV/dH
	 u6WhyHPlHJAta0BvZ9LrANov6bFVgCUMK0RtHpU7qWvhjF5t88C0KTkZu5U7vmMtPW/Of
	 dsjYb86InVOF2IALVlq6Gskdve5OgpPLl7UBN/e2Qwt24eJko++vZXqJGDL7ubOS23ERg
	 X6ZCDrQof8Ll0aXb9zLzH5o9IF6ehP3ItXkJJfeLbm2uJtU2XCbYJHZxGgioqXsAwCHvO
	 ss7m3B5b4dnZjtjQ+Ns5JnvmDlDTVLOZGXLWl6u4LOccTXzxMaXlOPUgv4sW7OBTIsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SMbaZKlwiMeQWmUVDKMVkeMNX8fbtqRo++nkYXVwqb0=;
	b=nfagQCpgqZ6ZbaoQbfQE52HApa6T/HBVUgp2Rfviq7oRgkhoww1wJ4sVSefBNXUuV/yA
	 imip5aCrBJ7vE8gmUHMMWODiDBGWMVnLVJuByFwdLc7n522Z2TZdI2B6J+FVor1MHZIeX
	 nRqLt9aT7SkXJWjRFcJ3v/U2bim65gWLvU0E6tVL7EcZ0kTGzsxvxNl55EJFktEj169EB
	 EzBKfJbLKmpekN+LZxN8F63R/JZ36NyJN+lOcEVdfVGE/i2miUoafB4Kd031jDTDcoJMn
	 pO3jTtfhG3rtzx6ueRV8KSoubKe/ACYr1p0m+OGrF120JEOVgAyz21ZV0zsHG+GZ2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TmVPMKAL;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CF7606A683
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 05:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CF7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TmVPMKAL
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aaeee5faaso1013680eec.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 21:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1798867594; x=1799472394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SMbaZKlwiMeQWmUVDKMVkeMNX8fbtqRo++nkYXVwqb0=;
        b=TmVPMKAL/R8f4GrBXheBMS+2B054eywfdWe4cPgx8bS3Oa0IXnqORWjvjfM5JPn785
         FZ5Hiu8PYKpE1eJUPuvRHDZyC1Z2zMIMhftZ7s0blmrbEt236M8pIcAy4PaGvNeTJY22
         6Dv/V2A6fW/IT7oK6IEaCLSGtbEW7phPRvUOhTUgyAMx97nPjodmSorTLdSswSKSFzOw
         hl8aW3wMJwTpo3Xyy5lkMqcU7hHeI2NC8+84nP7uQsTT5+iCSf99KKTGwB9kFbhKobrK
         epbegyBOiFUoqUE2DklJlejXmbLOoimABwcL0axFYEOyNg+TuMYECt5rXgAbRGwC764q
         Vdsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867594; x=1799472394;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SMbaZKlwiMeQWmUVDKMVkeMNX8fbtqRo++nkYXVwqb0=;
        b=cQqrj/q+8niIwr+symzK7MPAmcUTT5ZNQMlthaVVPpFxJcnC0bRL6j/7jZnxmm/9ps
         ffze3A8Y0kEViQO7yAPqD4ns8A1qm90O+6HgqUDawei4lAT7J6tYZhMKc4QNVElIwlC2
         fOrTNwfiK8L8C8ZhgrpPW7gHv95+4Dk/eZbS9x03LcxRRf+OVhPwf+aVyK70H2/xOii1
         vBrzPuzyXX287WnaAqtckV/0w5Ls1pXbNmS9g4jjxZ+gzeF7q/9cM4lGbeI0omubi1ov
         hOdzu1hDUeg60WvamAxvqV6zFopwElLwpBCOoLgEspVo9uucDYeJKBN5p+62dyAONiAz
         JnJw==
X-Forwarded-Encrypted: i=1; AL+hErGoGC3I9ivWl+A/GzcJh/XduBufF1hFU0gpaBidLZZP/mJZEmAMmOsM0JUysT/A+v+5aMbjgBRbdmDX9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGiCtbCOC6Sq8oiKynAhUl/sp4Yj918ZwnvqRwpPzmcjJxPnsgZ
	GopD2lNhvoCne0J3V4bHPvUYajmdyR2zr2W2FpFmInPbhn/nfSZlLwbgD/fsB3z4Ak0=
X-Gm-Gg: AZFdTZcL1sK5ZnkjzMOgXGm84f9ITL2NSZxWEx6sM9VPujVl+v6EP1jGBeghTa5AeXt
	QRF/N5cKqIquNHmRl2OkKS9ydToCIgPC/TQ/CQD1m8pRXbVomkY8S72gH2DqFXbOUqJAGXskKs3
	IB+AdqRNr94H/xU7EFAkOmpths0QG1KKQuEcUoigO2/u38A0ewGKGK+CulN35vCoxAvm/eGCU/n
	KYTd10SgJNxsvgJJONQ4EqCkQ24oQY8ZwwHdaSF1KVxtBGtawtYWCVZCMc0LqqiCxbByXhhVZ5s
	uAy/WildF8j4e0M1O2Z0mlPozXn0qEF3nSDeAViWUJ6IUgkE+NRoWmI24vHTToLYOVOJtsIRfXX
	k9IkMDjZlqvPjKamhyviVsRDuUfwks53bHz5lnp0Dpm4zWcc+20IYJt6Tfp1OFo+xovZ0CH8LL2
	qPNUhfQxYMjE+w2lJyXVyPDGk9My9ggBfwV2UZTc93r8ADurMEGjQ86iOsHFTeWEaxFUyRideVF
	ekjSm/mdxUaYbSBFmvEOd4nDN9Kv4ydDX3anu+8iiSqCudV98zizwheWTFmDVleQHMIT/wLVq+3
	4BerKS0+AuzYd2fuCJhdZmo/6TlK+cXFj59qzv2lkjbjJ0pVFNCSfglghBTFeWRvhJnfQSfZGLM
	TzeoQ+JyKZNMs1/7/nktkHRjfTllnAdI9CePfj0WNAz+O1Rvv8E4DXo969g==
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr44469312eec.2.1798867593554;
        Fri, 01 Jan 2027 21:26:33 -0800 (PST)
Received: from kenhou-claw.tailf09bb7.ts.net ([2400:4051:e0c3:e700:32c5:79bd:d4c4:da52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm76590709eec.9.2027.01.01.21.26.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:26:33 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: Kenhou Iijima <kenhou@kenhou.net>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Denis Benato <denis.benato@linux.dev>,
	Zhouwang Huang <honjow311@gmail.com>,
	Ana Veto <green.koala2979@fastmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Sat,  2 Jan 2027 14:26:30 +0900
Message-ID: <20270102052630.195573-1-kenhou@kenhou.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAFqHKTmvfbbz_Jhv6+TV2=E3oRbsO+zs5kNzuxwOu4OxTCzkHg@mail.gmail.com>
References: <20261219155933.21417-1-kenhou@kenhou.net> <CAFqHKTmvfbbz_Jhv6+TV2=E3oRbsO+zs5kNzuxwOu4OxTCzkHg@mail.gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Derek,

Thanks for posting v6 and flagging the stable dependency. I have rebased
the ACK guard onto your v6 series and sent it as a 2-patch v8 series [1],
with Ana Cc'd:

- Patch 1/2 ("HID: hid-msi: Guard against delayed 0x06 MCU ACKs") carries
  the drivers/hid/hid-msi.c changes only, with Cc: stable@vger.kernel.org.
  Aside from a one-line context refresh in claw_rgb_queue_fn(), the C diff
  is unchanged from v7, and I verified that it applies cleanly on top of
  your v6 1/9-8/9 without patch 9/9 as well as on top of 9/9.
- Patch 2/2 ("Docs/ABI: hid-msi: Document -EBUSY from delayed-ACK waits")
  splits out the Documentation/ABI/testing/sysfs-driver-hid-msi update on
  top of your v6 9/9 without Cc: stable, with a small wording tweak so
  the -EBUSY description explicitly points to earlier commands (such as
  repeated gamepad_mode writes) keeping delayed ACKs pending past the
  wait bound.

I re-tested the v6 + v8 module on my MSI Claw 8 AI+ A2VM (0db0:1901,
fw 2.30, Linux 7.4.0): flash commit ACK hold-off (~558-564 ms commit ACK
plus 35 ms quiet window), concurrent gamepad_mode reads during an open
commit window, post-commit queued SWITCH_MODE ACK burst drain, -EBUSY on
profile writes and 500 ms RGB worker deferral/recovery under a sustained
SWITCH_MODE stream, immediate -ENODEV abort on unbind, and s2idle /
pm_test=devices suspend-resume all behaved as expected.

As a separate note (nothing v8 needs to wait on): on firmware 2.30, a
READ_PROFILE issued within ~15 ms after SWITCH_MODE lands between its two
0x06 ACKs and gets no 0x05 reply from the MCU (-ETIMEDOUT now that 0x06
no longer completes reads early). Letting READ_PROFILE wait out the
quiet window fixes that cleanly on hardware (60/60 reads across 0-25 ms);
I plan to send that small follow-up once this series and Ana's v8 settle.

Ana, v8 does not touch claw_switch_mode(), so on top of Derek's v6 and
this v8 series [1] your only rebase conflict is the resync-recheck
ordering in claw_switch_mode() that Derek noted on your thread.

[1] https://lore.kernel.org/r/20270102052129.195389-1-kenhou@kenhou.net

Thanks,
Kenhou
