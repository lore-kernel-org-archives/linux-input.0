Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946658;
	b=T9r9+mTuiT8sFOOX3hLQ/IKaJeH8rKrt04xP73/EHdFJBBnfizCYWXdQtLrdEPl8h3U6
	 XqqK2KPR/gSWbYxmdAJwGhm6xQxL9B1qVlr/uWFrjXHETAWyc7+n3wye0WW7I4loyh1q5
	 quD4TM9DO1bIEJxNe70xL2YrnCsonqlmp07DELrzgKTjpMHiG+Qnb4upP0Oua8Z81gLQ3
	 vtTeQZ/9w4dOPuE24IYZ6KDG4yrT44BtN9M/CBftJNf6ubYPG8VaQOuq9iXeSpxbQwyHB
	 38vBJCfkFMaDnuA1WY+jIK8OE8FKPVC8JPP5ETaCh3ZEEvFkkINYe4KXvMtu/kTjTpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
	b=epwm5mEMoLX8j2+mXdYmzef7bi/k91ZfUW+iat29oTAN/FFTnsoFt8CvptrOaB29Q+Eg
	 axW76fJ1fp8hCIeTqYtT2u0RE2MuC71EBHOBy1FLe+bN8JRpvSrq7+YHvn4jYsTIU0Z8j
	 NiW/FGc4ADqrF8SRjRHgF11lAJSIudoCNmAyyhf0nj4rCFFp14LSVSvcSjHS85WXPBCR9
	 GxXVOsikH7UF55dxnF7wQtg9d4nL7NuFnoxjIWgAUV2qUY8gZjKgVVa6vjsGnJ2z3Mfc6
	 aR7X6ru2aufKhyPusfQVwxgnrOkgXj4meA5bV9Mc+h7yV9plhKGFGyLO+15Lj3BUnkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taZzVND9;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAEF606A325
	for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 10:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAEF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taZzVND9
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3adf9b1f5aeso88808971fa.0
        for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 02:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946656; x=1796551456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
        b=taZzVND9pMVVDHjZIePQzws0UCSogOrXrOFLM+UZpSHOn+rLGy7NVImGm7zWuEqcCS
         is7JuJd2etsvNJGpwHQDZ7W913TqQfSHeCKIt71qoKQjtx91QC57EBW5azaRCpiHZJ3P
         7xY5CKCzIlHOmldiPNVDtAuB+QnOR6aYfkVRBHrYBSUmuKtNXBYm2FZ5CPq7jVn7Y7z0
         dKzYZIjAu4kZf6QaHvqwe7BjqCo+JDZ0c8PEUQd3JhaWN7ZFV/IEdJlZv783ta/NUK1a
         0lGn1YslgtvFicHWfHrRbg7pNzO0buYpQXdx9YExiU5/GGrf6meC60eZfPg9XmkZZT4F
         ZHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946656; x=1796551456;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
        b=knKwfsJctZw/fI14nt/dXYMztaQ31WJKIXQvap+lBP9n3B/9ytaJT1jFRX951jTr1A
         uKyUkua1EqxGvynfBZTw81KBqN+8tZpzU87jh1loGVTnGTfEDx3cOH2pvmsYEkJRkWLi
         GMERYtpS+RlKUHCzYkd6j8UHXyN4jGZtUBLhW8X2qrw5EyO4lk1eqDy62Q63SB08zwYa
         EhJdbhZWSnrQTel5oVtuuDIXDUqhE2dETaczpPRRG6gvLfhdYvJN+y6PLoCGenqNthkV
         dscwAZabZU/U3HP5yLry8dc2Mo2kbL7Ru2mahhbWZvqtObEhSNJpb+OjdKOwJC2kabh6
         nqRA==
X-Forwarded-Encrypted: i=1; AL+hErGTT3vlWc4SDrQJXGSKS55KAbCo+ihze3xeCD4SG8UyX4sPWQr/9XSQ2uYsAsslARfbWED0AQvVMEmYEg==@vger.kernel.org
X-Gm-Message-State: APuU4Z89pCznAQN6JlY9xelk2vCyx0FK88XCRyBLzGaZIMSmygonZZ7m
	5flYxyhS7mizqg4GTwld9zccqtQIQ+paS6CjwOPbIgY3Am+mhY7nzBfS
X-Gm-Gg: AZFdTZdYPU8pMKpIm8TjLQb855ouKA7IgMRWYPhouxh2oI/cbG0vaAMEB/WzuAFUEEF
	gr8abXxOpkXDfzFpEMhSWQLzVwrZI1thLWqvm9Cofxj+xa9DmqeujmkVUwFvDuF/mWkaQai6ctJ
	eDnvwO/eDlO23aNFBB+lY/CmqIkPIvxzUeYWZgLu45Ufdc5/ntdeyy8mtClgHVHcFf93WH/u017
	zGlIdpal5du2vFmP5kXr7h/rOEXoxHrvJ8GMLmUsR2VMOHTDieDpLO6cBtmLlA5OcQHiCQWdon+
	mpulywVKxAbpmzerjSmzw4QWjX/gVrKdPCVEJpxQ/e6thuufCpmQJTSq1Elf9G6sGhdMYGMnvIC
	64+EthqqcC6VESShrMDai/7U4CAY1fWCgIQ/Qel2/xBKJOmEq8AdZlSmLyAV/kWyX3XQBsAKDhP
	YWTiXHwsRCzXDh3TCpDCBl7dqsvErWrtf+Wej0T5qrAe7e1aLeou2z/dnMK57JlDSiaHmXlXo6V
	ceGnE/3a7frUWImahaEtVEG1zaWLZqnYK9OS5MSG2lwOcCk97Zt9s7iGWGn1yXa1P3NrOu4FqWp
	EFavLWCsJcMIeM9RThVtLvjV3PrwTAeJKYy3SwNhFw9r//IuAY23hrZ7xzAnBP4wSEQ1P4SLMit
	D/aQ5NsTHtn/MODG6uRuvflxGkBQ3U0Ofn+0Gj23mBbH6Urc=
X-Received: by 2002:ac2:5695:0:b0:5bf:a872:e73b with SMTP id 2adb3069b0e04-5c1b7c45af4mr8292563e87.28.1795946655562;
        Sun, 29 Nov 2026 02:04:15 -0800 (PST)
Received: from ubuntu-mnaranjo-hetzner.taild673f0.ts.net (static.121.93.109.65.clients.your-server.de. [65.109.93.121])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm7186887e87.52.2026.11.29.02.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:04:13 -0800 (PST)
From: Manuel Naranjo <naranjo.manuel@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Manuel Naranjo <naranjo.manuel@gmail.com>
Subject: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
Date: Sun, 29 Nov 2026 11:03:51 +0100
Message-ID: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

As the original author of the aircable USB serial driver, I'd like to
remove it from the kernel. The AIRcable USB Bluetooth dongle hardware
was last sold over 20 years ago and is no longer available or testable.

Patch 1 removes the driver itself along with its Kconfig, Makefile, and
defconfig entries. Patch 2 removes the corresponding HID ignore-list
entry and USB IDs.

Manuel Naranjo (2):
  USB: serial: remove aircable driver
  HID: quirks: remove AIRcable ignore entry

 arch/mips/configs/mtx1_defconfig      |   1 -
 arch/powerpc/configs/ppc6xx_defconfig |   1 -
 drivers/hid/hid-ids.h                 |   3 -
 drivers/hid/hid-quirks.c              |   1 -
 drivers/usb/serial/Kconfig            |   8 --
 drivers/usb/serial/Makefile           |   1 -
 drivers/usb/serial/aircable.c         | 160 --------------------------
 7 files changed, 175 deletions(-)
 delete mode 100644 drivers/usb/serial/aircable.c

-- 
2.53.0

