Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090869;
	b=fMcv6gfqCJ7tNft7IptImqPlA16taTljX4vMN2QzzeAC7sOc4ou85Gb6UnxgYaMHgTVe
	 xjnogVCJxwCGPEquYu/U2MPNy3mdy+jQTxEzkZa4Bp0+jZ9T+TY6LdYLCTJDAOePAlSr/
	 zyf2luYyFt92ONCoEpV76cVTpU+i0T8G8yeu2YKmBFCeQt6QfvUORASrVYORXYvnU4NDB
	 ujSR5bsxwv5P85yktDDCDDzkvsUOffREBjky5PfsezIOlpNbIFi1KRRoFkoq5rzrLC/Eg
	 qQQR6h92uLHtha1kd5FPCqP5oWo4TucNS0ysmVI+xCE9tZmWKyvkNRdkt80K41QkBGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+bv/H02SN01Y5L0umJFwWAT/GuGgJNeZ6+sbnpfYcFg=;
	b=AWPVu+7pSGsNormTAPeXviBmGYZ1YgqZ4qkqB9dYBKnez66+lVrq7rTk0PLgKU2WfMzo
	 IKG5wAAsPlpfVVwqxBbsZXPF5+TgZPUhfM5OK5vX0C6HuUmTDJHVsLsJ8XhFmbqzw7TCR
	 TbhkmB4Cg7CzJPDpiX8EDDeNOoVs+EmsoP2G+UfZPrX6N8py2Aj/8iSkQoUQ6ISKOI/dV
	 HET41GE76FBLC4UsHO7wXiNFVEicM+SehzaqDDzWLo/TQgWjyZo4L8O1fE6fxi3miN7pI
	 kp1h8CJo5c8xmj05a+CvVD+GqLFY33qhwM9JjM4siIoej5ZjXB6rSIFpVD1reE16b6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddGPbZHy;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C82606A320
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 02:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C82606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddGPbZHy
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso4244724b3a.3
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 18:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090868; x=1796695668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+bv/H02SN01Y5L0umJFwWAT/GuGgJNeZ6+sbnpfYcFg=;
        b=ddGPbZHyZiuBxPnbGjjdF5pWJbyDnBP+3JcjYmAgfnXuN0eK4ErMc9D1Pp45GBtkOf
         vNyzJ5W2rEYAt8sQPQPKDlwQlPGoedDhY4lVEW65tWmpbMYTYYA4mXXxoFQAPqO+ZqLV
         t+kM5AQQhjJHKHKR7FvpFy4v9pknWwNBUxZaU9ZqdvJF3JCJ43qUNcFebtRTx5Lmx0fj
         BYQylzUI47rDQPH/VgqewwrUzHOz1CJ7g/mNgfWXO4cIjDMrKsDbKCK0+Hytr8aEzFSL
         QekBb0B0HjqgVap86nBDT+wrNRX/iiNkxUf3QrTa3NX5XBAGWN14aPFAUXQvo3bbsytZ
         1Fvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090868; x=1796695668;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bv/H02SN01Y5L0umJFwWAT/GuGgJNeZ6+sbnpfYcFg=;
        b=dvmlD8phe8KveMYpco3Ow2oYvgVzgBmqnascklTLOTuasOaBC26+ddNdHwX4VByQ+6
         rhx+V5Xc6iWl7aVP94MJBuL/XdDNfUpGizMxJuAYy+MFKDemi9LmBD1mQm+LOMHRisYD
         px9be3z/TAlglHNK8UFv4TNZJtiaiMJcXCq62zb6rTXhJZAnyFjb5UTbC5JnjXGFVz/0
         hm+u5FETv3KtUwZi5zhfrzhJ7U0SIHgj+JYKUC1cKcecyFRVY5fcO9AOrGNicNUdUwA9
         4eAQKvJ5LaybWTcgZ9ORTavfuXzwj5zyrcXY3TqkIz4i0syvkogC93wA37HxTsp7zjxo
         LZGg==
X-Forwarded-Encrypted: i=1; AL+hErH4pbjg0vfUzzhQJZJGHLMGUtkb5dtSJNPxi6Te2Xxm15TNPuoaklCuJfKjBu/R3A1tlrVSCu87SWCAGw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9DBaMaa1bmWOayylrB+mBiSa5SJdyPvUsUUj/Mgmu0rvF8SPIX
	fMw5u1R5RxbG6V7KXtFYvuxgRm6U5YDSr8KLWK6Y83YjoHo6cRIvgGSe
X-Gm-Gg: AZFdTZfN001J6Rx1SZBMlyoB1SNrpIYmmaZbThspe7zi2PnOoTDhM71CwAZ7IRorXun
	Ddk8/Y8mGSp8Khbc3vb6iNpmu9+AiJlSGGT487Vqr3jNpQcGcFiiBO7vqzjh9ByeKKf3Xd+cCe0
	WUrdGTVjaKEhqgDJ7th8a+xT2lO1f4qz9MR7bgGqR5HHTAP5vR3m8EAEflFbYccffPp4jwLvxMA
	X6zVV9xMIIXmL/g8EfFtrDBPbBMU6kWuOxPNLfFd/XHXmcejaaZ5QeNzxV2mHd1xAoLtmvorL8C
	ion5d1NVtVR81luMaWPfOLdZ9JYJftW2Hg3SqcbknkCh/mC3HXyDpQ8Km55KMK+vu6VGhwaLf6k
	afxwrxLn0H/FIYkzL//g6C6AQEpUQ9IKeL2zKRl2KiUskL2JHppfwOwoYSeUN0Gix0mmsJ+/Iq/
	9l6Nqol0h8bziC/9zj5VIX+YQ/4dYcH4t+sKRjgxaHHIgKi/uAFFUs8LNLOuKewm8FPPmwMafoj
	Y5fMzu4cGZ1wDELTDjB4fEHrMdg3VG+IoP9Wyp79ZHJ1NN/h2jpI1wR9e68aNdRhspluKpxjjQU
	PgvpamwPwscUlctxC089K0Zc4S/Fdw5j3iu/noJiAwdzcht3nKO+KJDoeRB+XOEXTob1O4EueU5
	j/GdEGgIEsUhIeAoV+SJLFZ29Me1m6ydDRshqfmVxKdoNv2eb6SdAIftGIEd5L+m+hQ==
X-Received: by 2002:a05:6a21:3983:b0:3e2:97ac:274e with SMTP id adf61e73a8af0-4014e74c103mr40786599637.65.1796090867996;
        Mon, 30 Nov 2026 18:07:47 -0800 (PST)
Received: from sanjays-pc.govzhome.govindz.co.nz ([139.180.95.49])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c38sm19147806a12.2.2026.11.30.18.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:07:47 -0800 (PST)
From: Sanjay Govind <sanjay.govind9@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Rosalie Wanders <rosalie@mailbox.org>,
	Sanjay Govind <sanjay.govind9@gmail.com>
Subject: [PATCH 0/2] HID: sony: fix RB4 PS5 guitar battery handling
Date: Tue,  1 Dec 2026 15:07:03 +1300
Message-ID: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Fix two issues with the battery reporting of Rock Band 4 PS5 guitars:

- Guitars that do not report a battery level send a level of 0x0c,
  which is currently reported as a discharging battery at 100%. Report
  an unknown status instead, as SDL does.
- Every such guitar registers a battery with the same name, so with two
  of them connected, the second guitar fails to probe and is not usable.

Both were tested with a CRKD Gibson SG and a RedOctane Games Gibson
Kramer connected at the same time. Support for these guitars is added
in a separate series that is based on this one.

Sanjay Govind (2):
  HID: sony: handle RB4 PS5 guitars that do not report a battery level
  HID: sony: fix battery name clash between RB4 PS5 guitars

 drivers/hid/hid-sony.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)


base-commit: 720806515cb6921ab05caaa6f470f7054b56385e
-- 
2.56.1

