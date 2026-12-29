Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544806;
	b=bAtEi6nDPpmoOqJk0iqR1gGLTKuPlhES8TxRKPe+e1yGfVgDESIfEOaSJfiPG+N664yd
	 sAtzLZQTo128pY36/GC9bvic9DZGHRSO0N8ZZRefjmLChOjBRjav7I/id5q53/7DfPKfa
	 aQ1s9Gl6oU1V7G/p513SyZ1e5Ud5hSrMAaA8OjpGAaoQxxREd8vpdcF/dltU+vYHmHfZh
	 qNvCqBeuidYUMGrd5pIAeLykyqmebYl0eTvWLuzeUPx1tQiZIU0gyal+mUefgbeO8zqsf
	 r2CPFBB/oE5+8Ty0sm+faheS3IITQaX8+QZ07NYf5CpJla6RcLAJctycXrxPoFxJARw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sLAJjDVnbLFYkrCFytXhJDH9Zy58tFe1Uz11MsXL83s=;
	b=3JyX+gYLjlu6/RPe7Z6EGpkyyZX55FMcnKDDIV1vUd1MXRVMmHceW1HRZC5/mW69UakB
	 koxZy0o5BYNH5Rj736QY2xKdLXDNE8kFBNv1XuID62Bf/EXByNpdZfxoBWgVln4LVDIrT
	 EQitSVxN3DRegjM9G7x98sKDvRW+3XPzTukxXVVqSt42VhdQrzOru2BxjGGJTuJIuqrLI
	 SFtPvfIrQMATHK53ud5cehckGGxFS/Br8yXVl/jl4ZEzTDmDh4ryrkIQpJIEJxndc8p1J
	 5CR66wj4QAZ7VJLjmyyRmeKxxWAWYIjRcO8kM7jPfuRNJf25nHnY42T1YVtW/MqAtdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrf88MWv;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B9F606A330
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 11:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B9F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrf88MWv
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f16819c856so1490878f8f.1
        for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 03:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544804; x=1799149604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sLAJjDVnbLFYkrCFytXhJDH9Zy58tFe1Uz11MsXL83s=;
        b=hrf88MWvwlMrr/pfJEWKd0Niw3W8bfMAw3v3Cha9+AR7wllIkqDcVrd2wi+wLLr3gt
         vjRsehlnTirIxIiv457i58URoQjyCQSjJlDVpb0W76dHOYuUyohPDW9kMnyG3TglgEon
         giodaLcc36wHQAU0TKygb4EV7htVI2es3/AHtm4BDaP25cL8ow+gorU8kcjBrhLR40Fr
         tyjswKU8cLVcjjPO4M7Ov7hEt75iDGeBwQfKo/2zzsUjE89DVPBzEbRdo/6coRRs9GGy
         0niYDmhlHmfflbfQix+Zhhly4lMo9pwjE6eSuWyo+fwnsid6eyPbwNpJB6zw12iWw/Kx
         kzlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544804; x=1799149604;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sLAJjDVnbLFYkrCFytXhJDH9Zy58tFe1Uz11MsXL83s=;
        b=qwhHHsmoQ+G0YhY3l4TbSOY31rPOb8Od48COMZCsRRDRt1BBX0GZj8sQYfnADVAQK0
         kDJ7Gy+OyjZ4ChpLxzCZ8l8Lpufjo87QmyNcof2p4T85yJUtc9XjWs5YxGiXAqPs3dhE
         LMRSwnfKRgIIRByoLiYSKCaZTmlpGOpDm4lXraQ3O4ShO/kcHAk50QEsSTYeNVJJzmIf
         OM7W7+ZphWkLoiWpzwqI5L2OkJlcsQlqACmvAs/j08Tjt8N2FjhfpBUpgkLY//DWSCM5
         TZeG2bSWYYFM/zLQxisP1epqtgfsUcCT8616Kd2z0o7y/oaZOXazyH3hNUHSrcqAyBjd
         upeA==
X-Forwarded-Encrypted: i=1; AL+hErFmQjyaYOfn0BKfxcgKmkcH64iE/b501Z74/g0spNnniHTQ35Yws2Cux33qYit6+cCRS0WYItYtBysZTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1ml1D3RcqUA9ag3uUoabxNC0TuXSGpy0kJ210tAiwbLdYaijm
	7MomnxudBGnvNnYLP2thzY7iCyvq34+14Cw0VyM03+5UqsH96CxaUL9DosOn3g==
X-Gm-Gg: AZFdTZeysIZXBWnUAiyB2REedDI9GrVEbVRgGwz1RGQ3cTSWO1oU7E90g0iYeKAGTLi
	D0t8LZPMCHMQKyNB84435WZBi74FwD0ERxwLkBSOg/i9nkBQ9dmrmq/XZT9GCyYHISw1xMBU6Sy
	32vpMyB4cH/8216lGup349USnXnYi1Gp6+0qHe9XZS0r6pf4OTs7p33RUqsDZVqyPkrfwVu0GIt
	Z6XbfP3NuNsy6y1OnUQ0nJK4o7bbZARezulLvYQkus7qxG5VEVE012HaRlfFbUDfzIfirf3FzIW
	dutVp8Z9lj90t7W3I7Gpb2Lvr3Yi473QXaHSQWzhXFaBdE8qn9OQ/se/w2G4m3gCOErEGJX3tBb
	tociI6dGtg/07Zton7/kDQ8qgiZBFC2WcymNPq9cl+ZfFm3x+W8TJ7lj1YHXsjoZddHeJx0Y/x+
	ANH7QJfYCe0sJQpzsGm/pY50WyeyhiPhKlCOt39shjdax54w0RpcKMC6ZjRBdLkz7BOT6xUULoL
	yWZMfoMugHcFxt+Sw+w4bu7DN5ZhJP8rdoaLdY3BlxIBfs+7LRfQu7kZFF1CT+zchZkVcF7arUU
	5xiw3RWEA4ufjgHFSkh8yRgjJYtFk++BrPYWnpoy6Z3zEWHwYVOrBRje2oWSKwc3+AcwKd+H8jT
	+CFxF7TLKrUKnQCWury4uu5QDp0rNBhYfMNA4L4wU
X-Received: by 2002:a05:6000:2010:b0:4f1:5aa4:2c65 with SMTP id ffacd0b85a97d-4f15aa42e61mr20243295f8f.14.1798544804049;
        Tue, 29 Dec 2026 03:46:44 -0800 (PST)
Received: from meven-thinkpad.home (2a01cb088745e00090de407b41070a01.ipv6.abo.wanadoo.fr. [2a01:cb08:8745:e000:90de:407b:4107:a01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52678446f8f.54.2026.12.29.03.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:46:43 -0800 (PST)
From: "=?UTF-8?q?M=C3=A9ven=20Car?=" <meven29@gmail.com>
X-Google-Original-From: =?UTF-8?q?M=C3=A9ven=20Car?= <meven@kde.org>
To: michael@neys.be
Cc: jikos@kernel.org,
	bentiss@kernel.org,
	lains@riseup.net,
	linux-input@vger.kernel.org
Subject: Re: [PATCH v2] HID: logitech-headset: add the PRO X3 LIGHTSPEED
Date: Tue, 29 Dec 2026 12:46:20 +0100
Message-ID: <20261229114620.1639470-1-meven@kde.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224-pro-x3-v2-1-be4bc7b52ed8@neys.be>
References: 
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

Hi Michael,

Thanks for the v2, both points are addressed and the PRO X 2 keeps its
request and offsets.

One question, not a blocker: your capture was taken at 100%, where bytes
11 and 12 are both 0x64. The G325 patch [1] reads the level from byte 12
instead of 11. Could you send a reply frame at a lower level, to see if
the two bytes differ on the PRO X3?

Reviewed-by: Méven Car <meven@kde.org>

[1] https://lore.kernel.org/linux-input/20261226-logitech-g325-v1-1-8e16bf170248@nomoworx.com/

Thanks,
Méven
