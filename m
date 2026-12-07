Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679247;
	b=CaxXHUn6/JUH+BUuW0UIURVITX9QgkLkwpgCjKKHXnvtNiKBW/uK3/Vo8k2NyBC3Zp4S
	 VwkdDwcHNkNkkcVCdH/9m999f906nxM0vut06nge/QdEGaAVsSLwk6vuXTkZbJK/6nEdY
	 jSph/+BQHZbok5SpBu0vRr5siUcxBLgzqdPCRuJceXti76P2YIKfvkDHDyMz8MqnuHO0d
	 OJAb8hDttB6U0jEIrgFPH7HuPxq7H+s7FhLiCdotxBMkpJ5ei16xtxY2oljCGVGv4rvBO
	 W1SnzaqV0QkCArb7qCNKqBIdaEXQyYCRmxegk2aDfqQagD7lE1eecvelX0+/pu0f0Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=r3v5K22AoNzxQIER4pTKi2HOc+cSeasbVpn+pHmk2eA=;
	b=2XuKcPLAWmiowra5FDr6DZfB6NuDs7CTijw6Kzg2x1Qh1asCyEmkTfyIA4g3QT2pW3j/
	 /q7EutMvFRIHXJPIH3o3feWRuY6BWJuOU6pDlPZ7Op87wP/kjhYpMKUIDUoefqBAZNPli
	 goju4lVKYSXRJEd9EsHYYbsCP4Pvz+YqtGjZaejXcHnDwmWSNfrV4J4jyaM3dYzYOYjE3
	 jlOakmGvBClSBWiOWRPaRIOjd4bD6aV0pkcIyaxNUXExOoie0sL5dQ2lBQynS7l1Kv9wD
	 wItnaIkUXkO5PspTrYEoDTLinvQ98Cf+lb+JYKiaAYBJNN0K/7JCrELQqIYJO55YgYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="fgA/ohNN";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F3D606A31C
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 21:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F3D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fgA/ohNN
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so5025711eec.1
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 13:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679246; x=1797284046; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r3v5K22AoNzxQIER4pTKi2HOc+cSeasbVpn+pHmk2eA=;
        b=fgA/ohNNWhartWG34Ue6UeQN3O2Yvhg1DPZi1fn5GbMtbex5BqwqYtSQcvSFZbs7YQ
         x0VNvoxugy+cNXOgr2Vd8QcUzHj4KZ5dc8XII2RTAgKWOjMveLbsAgENasvbxdIGAtxA
         B8AKgzKXVH9HerNAeiQf+1Wjf+kKRNGnex00ATtGTTXN/omuuFci59wyUusBlxyWevmy
         skI/17L0RbaghyJsz57C1auH7ObhPtCNyb8cGzGwhJjaako7d5RsS26yt+Xh8mEUOL3x
         Eqy9WEQszforoi3Txj4OdGpKz4iRIUmkEs+eGfWTAL2DfZ9aC4s0EL2EIoQCIts2whnG
         bgkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679246; x=1797284046;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r3v5K22AoNzxQIER4pTKi2HOc+cSeasbVpn+pHmk2eA=;
        b=AEfa+4niqKmfknRKPJbXp/ZoWOSXrNB9JoqxmzC8byNmotSk+JZZml6bpySbNZGTMF
         od8QO0fiFeGwWUhCt1WlBvRhuFRwZ/r1kvcJHy9PNx2lZCrf2l9sWK6ePqfeLONDivpo
         NOWaLjO1jUuOaW3PFwVKx9p62lT6+1D6ztvJFB2T8g04oWY0oYU/ixsVXPfi9XTCQHwc
         ONCnpYh8P6O3Jehng1UlkKSKU4/4Wmzk2OxvrDQwq1g+YYk25dqv18b90XJIYqmdBBEO
         23hLIDMy1I5ICV0ilA9PtE6L8updJTcfyr8AtCf6hUBmH+6m0OONtgELMrKQLAs0QRSL
         cc/g==
X-Forwarded-Encrypted: i=1; AL+hErHgshuHjP54jynml9XBYgkRPXNBGP3TXs0coHS58HoV/NVa9ouOrQk+gWO4q1qAAXMO29iJfXlZ+skQaA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+xzff+hQ/xXqgfFzJ0V4vPBkl1HR3uK4TE7XdxfVCpd3QWLwVP
	qMmozdHcqRyQtRYDlN+69baTvwzUveAh/5nuoUrARrZasS9nv4q2RtooEgc3E9Obnhw823iLDbp
	iRRmkpO4=
X-Gm-Gg: AZFdTZdg230CQubSRdOEX2KRSUroP+NuF8ds73BXymEkHIhqryFt5nH9UIFL2+72eGo
	BW2QjqEkEOOkjg3hCJBQAH1zmvKrHXukeEDnjs7MqU8pX6BLb8OL4oq6mYOA75XUW4tsyi1OKzt
	BSmvdqZipVtlXePFMgWbrHgnQFlyz7fM8iQFKX2q53ZsWYOWFRhI5X5v12jxfXneUZyrPRgbPTU
	pE/6p/a8hODpDoT/8i9M04ZnBuf7AsYPW6TM+/VmkFuqQx8V6MOyb/wGZ/7PgfztHmxU/tt+j8y
	wwgLa9QrsFQB9yO8eUE8/143Iq/w/nr+JzXwwRJCmeXJ0G2YTW42dWuReNGaUsjCc/d5caFkFyR
	FCZ0DfwNgfmziZ+NgVKA+iCpYhznIuKx5XoTSL2KkgNHsFXWGc0+uoiNLHxzPvYb+vEbERnP/pm
	NYbR0dF0Fakk4amEQHFF+aHOW4XJuPMgrUypEXBp6L/LJ5v4j4Qs7wIzUCwhqQ6Ymo0WIEMiNtX
	JTLs6imQPFfR6y/8HlQkxzxH4ZTrhlbjEBfaZrec7LKyWD5BhBDgDGsfIX1iizOmyxmk/TkEVKi
	bLC61NinpS2hiYV/rc1tnbqT/ol+3F3NT0YLYlbb5ja1pDvvhn9NO9X54K00VIubI4OBde55rmH
	fK7VXgBa/xWCNVN4f/5hG7hYgGeS2OZRoOF939ZzrP03lmczN
X-Received: by 2002:a05:7300:ce03:b0:386:9ba8:2864 with SMTP id 5a478bee46e88-38751e57decmr11080446eec.0.1796679245522;
        Mon, 07 Dec 2026 13:34:05 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm50519900eec.2.2026.12.07.13.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:34:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/2] Input: evdev, uinput: convert to iter based read/write
Date: Mon, 07 Dec 2026 14:34:04 -0700
Message-Id: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqAIBBA0V+JWSfYQA/6lWhhOtW00FB7QPTvW
 S3P4t4LAnmmAG12gaedAzubUOQZ6FnZiQSbZECJVYGyFtYdiqNgu25RGNTYIErVlCWkZPU08vn
 tuv532IaFdHwfcN8Pw0UKonAAAAA=
X-Change-ID: 20261207-nowait-input-d2c28220a855
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

evdev and uinput use ->read and ->write, which can't be told about
IOCB_NOWAIT, so io_uring has to hand IO on a blocking device to io-wq.
Patch 1 adds input_event_from_iter() and input_event_to_iter() and
converts evdev. Patch 2 converts uinput and removes the now unused
input_event_from_user() and input_event_to_user(). Both treat
IOCB_NOWAIT like O_NONBLOCK when waiting for events and set
FMODE_NOWAIT on open.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Jens Axboe (2):
      Input: evdev - convert read and write to iter based ops
      Input: uinput - convert read and write to iter based ops

 drivers/input/evdev.c        | 28 +++++++++++++----------
 drivers/input/input-compat.c | 38 ++++++++++++++++---------------
 drivers/input/input-compat.h |  8 +++----
 drivers/input/misc/uinput.c  | 54 ++++++++++++++++++++++++++------------------
 4 files changed, 72 insertions(+), 56 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-input-d2c28220a855

Best regards,
--  
Jens Axboe

