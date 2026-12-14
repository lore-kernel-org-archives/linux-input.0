Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214230;
	b=vfKuBMkj0630JE0XYbNSWK3Hi9Dkv2bAUqnoM0nKZfu//XiC1//FMyaNYPWMbmYPKLPB
	 mbg2s1GV3lro4/PWjbwq6fW0N7JHgTsc1IKu6oCnb+0JqO/yyj1ladzWrLeMvhiIf70p6
	 18tEfx65u5klvs0wYRGlscvHO7A4bJZR+cnBo5TMY3AH97RZ+u1yVoxmZEIIXCf3fTsTW
	 17b5SWLnxF5mn5lD+qRTWrrkHKv/qkQu0NbhdQAZUxi5RyVtbk2X2dxCmQw7sOY3mff4i
	 wrKRSPd5pSxPovFvw941lIgRrQIjO89JSt6b7QcdubUlCLtpLMwLWquzYorRZoRYovQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
	b=utUvil9ekOnlmOm/3XX/mVeOd9uwDaD+I1240RctoGBHGjdmuKwp/Mwj9Ws4k0K4QeND
	 AGaqNF96JAby40PAYsA4ei+pJ4VqYTYJ82Dnm1reRJ2O/eXIlxrpRGyDv+ZHrakzrGs3L
	 atWZdU0Kq+JN4OIyXsUn2UHrJFJJhUtHjqWoYLGthW3diGWIY5IqDZVWkz5ts9qf1vJ/a
	 It0NwRqT0jGfJoyNK9jqC3nF3zYoAhbY7VvusIN2fZijl1EtjbLBkoCgXuE5eo3MFUa58
	 RnXtia291LEHkgLdhWkIyU0DdF9Xg6BkeCiOp1fUjbTsWtmVQobsJJT0hWagZL2xvhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwMHQ5Du;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55238606A681
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 02:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55238606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwMHQ5Du
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-53ec92375d2so1363707b6e.1
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 18:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214229; x=1797819029; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
        b=jwMHQ5DuW6M+ykzmdoJvUiBLfc4zEecxl2bEYYeWPMqLE8gWjGNH/zAooFpejyKSWV
         5Cr66mr7oqs/NTZI4HzktTxV19hPMCytgyr3UlU+paW6TbbGexely8GjWMIKKLqwUcQZ
         WFwkLsOQpeOMYIbOQm8Do9uX+Kv/P6MxKt0GPBblMrffNP8Qk6BvUnwaaWXv8KPG6QtE
         2MORi/GMYVUGT7q1ufqntpMkOnTB2cz1rHhi4l3o2SZcnKZgrwbhH3lOb3eW/I55S+Rz
         TaC4poPOX2nbEiJlekOWtQ/zpuSbyAV8O9frp388PAhN/cS5m3qNQDB6JT8Vy/rntb4Z
         LBpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214229; x=1797819029;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drkymBk22VNrOr8c8bjjwimOmRV2h4HA8+yxgv/nfu4=;
        b=GI6BIn/szoFTvN9CPljL9BNa/l1XgUG1pZ3MZAtSmBusNcP0dqUbqPJQTEW4lvALgK
         jgeDcNsKXkBnOKz2UAvs6ygyBAUhb16uqz8ORMeTI6AQ1wHdqYWsoLOdOQAVWEmv7CFV
         r1sOFizIcr1yilqadRR9NoFb1TcQEmdkfpLeQCjjrSnOtjF8MXLBkdBh8RJ9jDLLaV7E
         E6VdUjtblgMqkin8Z/eETIrcGP1Am+jUS2qxHEOxflAp0ZwO5SMry+JzGDerDg2KCtTq
         VdKhndMA6dXgas3ciJmAeJUySoZnwqbPU5quP2YUsGtLieiY7/c17zT/BosCA+VswrBs
         ESMw==
X-Forwarded-Encrypted: i=1; AL+hErH3bxdgbwX5OSeV3FWZiq0TedLyd9YQeQ7clYHq7n67nRnfFKVHQpXeh8f7t2S38k1f4H3wYlFQjNbwOg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8h1vyds5Y03Sc+eewlO8IfaGUiDff6cdbeIyuhdzU5pzDBbnoK
	hQjqf32IvKPDemgTybu6NEDT3NAjKr+48XhV/kGOoIiK3u+Gg4wWf+0m5s/aWPL3eKc=
X-Gm-Gg: AZFdTZez9dWV/ppCABZQmn6XpJFcZLJHscMLijiIXTFvs3Czd49lkg2+nDDX2z6pS5X
	mp8YgoPUxf1Wbl30z8+/2ZmVj/jTdcClfbv9TZdfla3WEGogkbVPeH4ZHqSVKthmg/oDnU46aHy
	O1cscCuh6atSZomYPYDs/3k091mujek3eaqwQ57Rhkm42BfedSqtax6yJdZ9YnDhFiMUfhU4KmJ
	X+Kt42qot7VPq1QdqmrZZLWQKrMWds5nUrggNsULf8d8RdSRHic6cCG/GgPYM6vFOd/D8HHbhoM
	ivLYylEPgF9RKFXB63ikLnITYEoAgxQMl8YbYr9NcmrKIwtZue3dPc15tD3bRtIItjdUeFUQjeA
	7hMaVBSQAM6xLS001RltZkGY8cwPWsQvlpocJl2cR+3y4ouoEjhziiEIqZeYjZay1CTVSfvkRLd
	MKETof9LQTZPq3CEV1O65SIxtXdH4PpTYO4JpvoHcQZ9FjqIjfmOz+HAcMSqXh4fW4bLMYEVI9E
	0rZ0ifIKJvA71x0KZw/LHzagOCc20RNc1vE4f/Up7AphZhqyfCAk2lTeTScZ+xySQ51F4KsAZKq
	I6r8Tp/si67ixjMLXpx3K4CYmKjBJKqrnnRHNx6qemRa+IC2AoCNomYUz99PdJOIEPdMdNTcDiz
	L8U28jX+0Z3mMle6gKu4U9wM7+ULBEg==
X-Received: by 2002:a05:6808:1b0a:b0:57f:b073:2402 with SMTP id 5614622812f47-57fe9b3ab40mr6795428b6e.39.1797214229356;
        Sun, 13 Dec 2026 18:10:29 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2ff26sm5119185b6e.1.2026.12.13.18.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:28 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: michael.reeves077@gmail.com
Cc: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	Hector Martin <marcan@marcan.st>
Subject: Re: [PATCH v6 0/8] Add support for Apple Silicon DockChannel internal keyboards
Date: Sun, 13 Dec 2026 21:10:26 -0500
Message-ID: <20261214021026.2367622-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/8] dt-bindings: mailbox: apple: Add DockChannel mailbox
      commit: 94bee69ee6d4
[4/8] mailbox: apple: Add DockChannel FIFO controller
      commit: e50337da92a2

Best regards,
Jassi
