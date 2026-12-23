Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992160;
	b=SsihKBkin1EVGi0+Gc3wpDvZJNji2AelsIphe7eoyUkjqtXX08tK95IKNLD+6v4R7zKb
	 nNBcmFTiuYzWJ+5yl5t5o2z5rStvWcs+rO2QRR6HZusRwxvgLccnzlFnehebOSJyvORbW
	 mxzBK8lQjuIU9yQ62hOvFMJyQu9NgmrOnwR982Yd5GR62i8m6C6V2ZhtD6gagd9AIkCkM
	 X1uTKR7t1afn42UkvvLA+pJeBfqLLBVh3QFLmZe8PxRm0vHJGDaW69ow0RGs0o8YeXbMS
	 NXa2+BD/1ef1cwIcsHIC2/+uFpXmZP9IJcCILxoG0RPQPSHBeMEiZI12jzCrH+Yk+fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=lD6sJvGmlO2pGf5VZd9rSIdoxKWY2UZgBEbFPBmQNeo=;
	b=G6RXPkce7uXCW7cDwB/eTdKU3J8mYa1LVKnw0dhSqpp2KLE00m1UsiKq4p2A1kqUltWr
	 0r/A90mfToZrgWUa8MG9tS42QnL259JZvP4RldkNCmqOeUqmO+gTVcJEAbZe2NfJ+oET7
	 /Ee3z7xd/Igy9YJUe+3xoORDXufWCEmBC0OXm0thJqlVjdRP/ObXBik+LUd9QsgIl1umb
	 JEWfveN7ELigqUXP7ZFboSp/RLjhcJMLVDreK4LFLiekRiHg/ywID1Cr6oqfD1gYjoXU8
	 nst/+QQfl1K8bj1PgjvnKoK60dw0dJCycLhe8LhQh6h0n3RK/dav1UEw9NCwrnGsBKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fO4b5N1O;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1E34606A339
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 02:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1E34606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fO4b5N1O
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab8092b33so2261523eec.1
        for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 18:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797992159; x=1798596959; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lD6sJvGmlO2pGf5VZd9rSIdoxKWY2UZgBEbFPBmQNeo=;
        b=fO4b5N1OsDwOr2PqWW6NkzFGXBLBZSJzFOlHHEKy4pjoQD/1kAjNdBdmg1bXiYpA54
         WM4jRA0qTPJhJxGQqueHJ2e8duTk3r5A1lpZM9KsnK75byxtIs2fqyJbTzarzrnv530T
         W4voZFnQQb5ONi/TGXoQn041yFOFpfOlLovU7fkA555wMLFM0LVW2qikiy606xYZkLyC
         UUYTRGvd3HMovNOYMfLpQiPPgVxsbnmE5HBcuxLs2Rh78UZU1s7uyZcsw7npZEWb9WHF
         iYDnCN+s7DGDgkujy98M3zUdvlsO8Ryeu4vDrE+GLDZYo/OHy1sVKgClqGgIM2YGr/wM
         Cyww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992159; x=1798596959;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lD6sJvGmlO2pGf5VZd9rSIdoxKWY2UZgBEbFPBmQNeo=;
        b=EQkzTqAuxL7XZvHTG3MX5hcrjEZ6LqbDPnAMxa9y48HkN8b8iY6KgH7NSor8JujTeD
         Aosb/l4YLAmNHymFj+3YrXQv5ByQHbAItsS6ajNv3C+YxwM0AVAuDtbeTP2xrXP57WWp
         jFv+qIraw0W/mBJKU6YHETolG2628yEHn7Xnsn9zZPs0rbKDFuaddMc7Og3a5t69d/jV
         mkLYKElCI+LpsM/SDF5kZxk1xUYVeLiseVxj4TinWOHuSN2T9eyAvXj1rzk4JI0flgLF
         BocWOJxNMgwK4GZTkTpqulO789fE5BLFY4jpRN8cyJzxdQNKn2VxNh/aNsqT4tkYrlqr
         7eOA==
X-Gm-Message-State: AB4q+uGP2FIk+mGKpxdyMtHurn7DxbynhKKaLx/cPpU2yX4JFwx4jcOo
	H0rsuNjpKJyWo0GNzdX+jJ5yowjD+xTgYj+jABvsh1SakW6dk5LX/Km1
X-Gm-Gg: AZFdTZfJc3PcLW15dmdn7WkRbq2Bd6YmdIuV6px2ogvlVikdy6tL3qimF3gg3Do2RRg
	S9AOJ4UJVw8bK3T9NpMGDJKa6S7RvjfxgiWBwEpIAUGT16dsXE6q/NeqqfKqSFSQ1Jmxw6qaBhp
	EJ9PypyrjdVHiCpL3hhOlhVmgDImSS0PZ7Yu61X+8C/Gh2NvXlVvSUo72mBxWWYAOwjTnKNxXFq
	Yp1YWgo0Xm9F7eSDlqWS0Z28okEe99MrUC+kGXJl4eDwVUaHqnIEYl3saJpgr1eFd9oa5qAUWPY
	bSBU3sA+qNf5ELOs+yjSImr6IqR5JHU3PEoz5WyvrjE8suqzSoc2yxat0zWlWS7VhMYs10fVZl4
	5bIKb5TMLqwKBFd3PlV6lebwe8y23HJ9aXxjOh9dAy2dKCNmQc0llqX+6YjChgzwfjEGuh6ydM+
	wnloFEjXF52RuIZR+85zW+h/IATU0uHnylYRDdw1V5E7S5dL96QvtttYsJP8/wFpOoetuRdL8S2
	elzQEvSZfJRtncPg6/6UtKrUwW+mPVohXzsP+1GwwEAoBd5C4/ZTU2FXDdpIp3w2ImVyZv/MX8g
	fcIM6WbwQxVL4Zb0a31L5Kzvz+iCivdWe3idsLxCiMIcxRyxHNGPc3ji7wtx5fW3x6jzJ7HnU42
	9iRJpE/W1yV2er1MG
X-Received: by 2002:a05:7300:7312:b0:387:217d:98d with SMTP id 5a478bee46e88-38b2795968bmr5004300eec.32.1797992158663;
        Tue, 22 Dec 2026 18:15:58 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:805a:cc78:fd7f:8838])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm39764855eec.26.2026.12.22.18.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:15:58 -0800 (PST)
Date: Tue, 22 Dec 2026 18:15:55 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pepe =?utf-8?Q?Garc=C3=ADa?= <jose.garcia.robles@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Input: usbtouchscreen - release Elo touch on untouch
 status
Message-ID: <aysu1XZmBATHQf7f@google.com>
References: <20261222074723.594658-1-jose.garcia.robles@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222074723.594658-1-jose.garcia.robles@gmail.com>

On Tue, Dec 22, 2026 at 08:47:23AM +0100, Pepe García wrote:
> elo_read_data() reports BTN_TOUCH only from the Z byte (pkt[6] > 0).
> Some Elo 2700 IntelliTouch controllers (04e7:0020) send the untouch
> packet with the last non-zero Z value. With these controllers
> BTN_TOUCH is never released after the first touch: the pointer drags
> instead of clicking, and libinput sees no new touches after that.
> 
> Packets read from such a controller with the driver unbound:
> 
>   54 82 d5 0d 1d 02 3a 00   touch begins
>   54 81 f8 0d cd 02 14 00   finger down (sent while touching)
>   54 84 f8 0d cd 02 14 00   finger lifted, Z = 0x14
> 
> The same panel works on Windows with the vendor driver.
> 
> Check the untouch bit (0x04) of the status byte and report the release
> with zero pressure. Controllers that already send Z = 0 on untouch work
> as before.
> 
> Tested on 6.18.19 with two 04e7:0020 controllers:
>  - one sends Z > 0 on untouch. Before: BTN_TOUCH stuck at 1. After:
>    one press/release pair per touch, and slow drags are not split.
>  - one already worked. It behaves as before: one press/release pair
>    per touch.
> Build-tested on input/next with W=1 and no new warnings.
> 
> The problem was diagnosed, and this change and changelog written, with
> the help of an AI coding assistant (Claude Code, claude-opus-5-5). It
> read the raw USB packets from the controller with pyusb, captured the
> evdev events, and compared both with the driver code. The tests were
> run on real hardware.
> 
> Fixes: d2cc817a7697 ("Input: usbtouchscreen - add ELO IntelliTouch 2700 support")
> Signed-off-by: Pepe García <jose.garcia.robles@gmail.com>

Applied, thank you.

-- 
Dmitry
