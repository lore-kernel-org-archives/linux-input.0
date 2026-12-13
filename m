Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170861;
	b=08V0cpn+YDCsH4idjnJYCw7l1T6l3J+iW0f0NaUCeAZK3igVwuzxkZpuCZ2JBAn1IGSq
	 Amql5Lkhw0JaDCplNObn51ztDwpcisa2YpsrXGmyBFYRyrh8dk7QTli2I0H9bPliQsc9b
	 vHRl9LfEfL3baGy0dR9oyM+DUL1IVijdOnlNL9Z0fXWA0dyrcewgaGGIR+71AnmvmK7z0
	 SWl7WfPbp0tS4NcRBwk80ceJO9awSHOXjGi7fdoA5P244qarCkVpMkeH3C9f2Y0geRMsa
	 vWky3eyyokoUESS8iLa6M0n2i+Ja0xM0CQO1pDyv3pCd3VEasX4baemOJPWMqNh9+qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=;
	b=Rs9f0MvFdYTPzywzx+n3wDvpYx9KrujYV5wb/sTmKPiYj0wR2wsZNGrOm80GAHxJ01h/
	 g4QT8UDfiXJJU6N5bjcShzW6oz8CXxEESojwelFlxHUqCCPJsas51fsX53ivHYWCdAudU
	 upYnzPq13aKaSk7UZsO15L8AMhhAp2gTR4ics2Gq/WekGpSM9hhG5NXRdTMMQO2xNPqTH
	 jLVzuJ6j03jcCO9X30MNYSNUMUzYV9+qVB1Wb6a6FeGvWnQkbUOm8Y7HfiR7GrK+X+B92
	 nE25cK5TqBwECcxRHzgtxQ6LqMqKTqsOuvZRQjcFTXQxgJY2pc9RkelDFjKiPfC+NZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvDOvFgB;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EFD606A327
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 14:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EFD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KvDOvFgB
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1336393a91.3
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 06:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170860; x=1797775660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=;
        b=KvDOvFgBcuDmtxulAK7qLszA2kIdGz8igCPFPRgcjo7BDGUtsOHu6Gdj1xnOTEJJOd
         VECwUMaeJpKtK9IqxnftlO5dqKooAQYFSZZxQQSUlMRCKu0/GNma15vPBzAp3L3AWC5L
         1Pybsb6NROBxgjjBd1Wg1FlNSR3mkNO4rqjZt2Pf85AvFR3NwiBxbGvhGimOzui9QBkl
         BdeytPb4bhXf148w5ipoivTL8yV0T5t5i7L9zsRI0QZPLtLGb4dKaTfzejGPM+4VmG/T
         q7CL25MnPbkIMy6ylEwjv2hZaLe/Z1vDIpn7YJv+wmgSw3pAN6DgXGRkSuqnhTl/+s0S
         rOSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170860; x=1797775660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u5qk7G6gupFSmk2rKgUhRKFx1Rd0Iohlf3xtEcUe+4s=;
        b=hTpePOPdDzm8JdQ9T/7wPnPG0OPLZd/7nm59onceUqQN1cSU6gy9IZ4Ql/wCnY4stu
         +GjLsAb+kKF/v/uuj4TCvBpu2p/kktzaazXVUle02iGo9FG1C2KS0fMbqVzC/rPwt9dO
         4k09Aa5XCCwiQASfU5VxxQSqEZTyG+j4Er3pl4RU516Bmzu9KfBxPiwbS4sihCrvb1iy
         FK1pr0JAfkbetcZyHliz/KrN3xlGhXa5Ch3jfGPbMyZjiix1CE+3RU33sU9/uEJfJthq
         HBYMXsN92UC119aVZJfjYAxGNmpAlDWRp1ijRTzeFU2SH5lAiXwH8Ce3/comvrT23yRb
         bU9w==
X-Forwarded-Encrypted: i=1; AL+hErHxuQGmycXf2DURBXkK1q+70dSny2Ji/glR8RVTXyCFTdzEG8oWdOUiSakn/XLhsqm4oWTls1XNrRS3fQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHwNC0WrYd8iUVs+Eghn4+XN2E8H5yVh+JPYtWZHej8B4DLRFa
	SN2ydvLROSq8ZcX9k4LItawPArYO+kCGi9FrXOVldkyj/UfgPuj6C5pA
X-Gm-Gg: AZFdTZdwMiy8sjNtjpWeRxYX3XbNnjpCfjrCXDjqpyJK3vA33eAca2UWA3Mg8hSVabv
	UmzIClijmfskefmmg4nWLhZfuLCEIqWYjbk91BWw1gMHz9+vqfyg5CydTHm6cvxjm1HoyxSoC1X
	PTERsP1R4TKVu/ccFJmwNPHS3h+4iNZ8KdenpCsqN12Q+ejICYIIWGXjb/84V3zWlc1ArvtYkoc
	eSbMeRwHrlWGjiCWGcM8qLCWXc9BT5sn3iNLP3AMBWH6oiNKgUjjbbAtQhe3wK5aOyH1xEdRpKk
	xIAu/950E4BKO4qVSDR92ra4pLGsNz8vV7Nx5Q+w2gFs74prjPT/mI/jw4G7AFsOzTtf9IVtjiP
	gZtqGJtDO0+4easlxrY9LCCQFHG5LmKphHPneotlOrtruEiH9VUm0xkoQZqN2fFNyW7ATfhHitv
	vGUWiZzMNJvO2YH17G2W/eBy4d9iFy9s5CqyzZ59s+fr1J5rMHBzJUUdUGUGWyifs2f05amoAXP
	GWw4gV7t/ROclFWAdW6e3DKQoCuXxxZPAbPc+LsPLf37p7SEU5Au11aKHjJrT0k+Ba367Ins3dm
	5rO3bhvZsPO9ibD1TDX89HVnswiYUa8xsveXu5UOvIJpxBhKL3HotKDeZPEQZhDrTrQ8GxFaaYd
	vIA==
X-Received: by 2002:a17:90b:4d01:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8e0647c76mr2960541a91.22.1797170860144;
        Sun, 13 Dec 2026 06:07:40 -0800 (PST)
Received: from 192.168.0.11 ([2001:e68:5474:eac4:d039:4f6f:f988:cf5a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm11120100a91.13.2026.12.13.06.07.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 06:07:38 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-input@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: Re: [PATCH 1/2] Input: mtk-pmic-keys - fix MT6358 long-press reset bits
Date: Sun, 13 Dec 2026 22:06:51 +0800
Message-ID: <20261213140651.20702-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126000706.15649-2-iasnezhkov@gmail.com>
References: <20261126000706.15649-2-iasnezhkov@gmail.com>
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

Hi Ilia,

Compile-tested and verified on real MT6768 + MT6358 hardware (Xiaomi Redmi
Note 9 / merlin) running mainline Linux with mediatek,long-press-mode = <1>
and power-off-time-sec = <0>: holding Power reliably triggers a hardware
reset across cold reboots.

Tested-by: Dracen W <dracen1111@gmail.com>
