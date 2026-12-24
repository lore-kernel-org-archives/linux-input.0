Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075751;
	b=ynilKM9oVQ6oWghCFAffhJ5zWoTN6Rd3GF0gDyj+KmnQFg5IZrb5Y2Cbz5p2vJ3Ivwdb
	 00flWqdyVaslyA2Ir3MhyG9QkQ/O7mam/e4FBVLl35UKtR9IqRVf9K2vKZQsPhHFwvLD5
	 hkE6Z5hBUt3AwxcJplWkhkRyuQX5J7s+u1RBetN30u5E7rbMMdUmGCnLdMby47Kg9Pz5D
	 1tvQigOnQ7PypDBU5nq78oCe70UDmRTK6iLpAEe1xAVb88MqrPlflG94CounCr6OT7+Li
	 GriY1BsSaf0Y9wOU4cG2guKBF8Kmzgn/1aqJObfgttBnvWK7BFYf0oCOogVWNFfMklA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=A5I078Xctq25ShoM5LxwRwylEHaxXZDHsip1Olju5VY=;
	b=RJaYcKdyGMZvLqDfXxmH0KOQlKnzK+Br2oDXDdlBMNCfwlspsVR6tNwdrL7j9sAMoLUX
	 tcS1IOynZKvtYqKAMvt61pS9H0C3C0SSeR/cQBN8p0tn1Wm4uawqHpCN++BE2ypRJhnEG
	 9ShpXT4uZFnqZxXOC34td98UslGeyBFomx71mVJ26EfMKMGWP6Uv+ttb3bBLXjUD5XXt4
	 X/CRh7o+TqfWSMEnaKaFjxNwlnjp6CkKiXOB/Cv8GMZjl5sqevXWqaYmmd+joZnYvHBty
	 J13QJbujNujO4fZEmPCfOl44TYgkIbPW6JTzlcb6Rb8+Z6CQ97qIGLOA44+C+TCcZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LTCQwAhP;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9160F606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 01:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9160F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LTCQwAhP
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso34779f8f.1
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 17:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075750; x=1798680550; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A5I078Xctq25ShoM5LxwRwylEHaxXZDHsip1Olju5VY=;
        b=LTCQwAhPpMsZSTQarD8Iq79uweVsb9QQrGGyqH1OsnBIJgdlY9WnvPAx86PKEjwUWj
         An9VWOKxxAmGsW0Ng6/lOxkTurWkTVGWC0Io9wU8Etu3pbgMXGnQ5K0vrgN/4r+t7IXi
         /ctnGrZRtFCcCN7AcDn94AJf2gyE1rgPrdNYXLSpa5y0FLpXUHzijpY8iurnYzGfTMAT
         YhXzKAGkqEUFXMfr5pDT8DK31Es7iifuKciWrlRnZOUktvwaAO2c8IVcFkpcDXWSU2NA
         8rIetFQmqQGeOlTJI90M5tMwvIpJWAiJP8dOIS8HNmFZA1wIJlpT8fEslnFG6eXbhmeV
         7wiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075750; x=1798680550;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5I078Xctq25ShoM5LxwRwylEHaxXZDHsip1Olju5VY=;
        b=jsoP6omygLvCliEROguVe7puT/CRSF6R29MpwlCmoKLKZXOqBeIWFy0h2/Fe2J4/Fw
         Ld4rXJOIXP8dsrqDPoLguJPFfko878A9i7gbwwOrVZjJ6RFxsaqcQziz2/NKhvGBjHME
         j2Cl2YxKKk9K2o4andIHIrqt79YmbzoDf1Hr37s/pL6NRUXrqb302OULhj8vFeArcUgw
         k7ULugvA/bpFr38uFDrT7dTV7AAG2W4PqoPgb7TJbLbSRoUoMcua7r1txVLGn2s2QDP3
         F4O5hn45F8xibRtdhEGGRWbWnyJMk+TdzzbFEcS294ObP+8ZvpaG5crIT9dvJDa9C6d7
         6U7g==
X-Gm-Message-State: AB4q+uE3PsQg65/R8hb69SXSY/FJIV7tZPddXawsRmPy3V4z6jXWqYkL
	rcX3GQfxNtEomf7yRCOWxvi4KgYiddMKl0Fl0jR/UYJUi1SGKN/ZAXE=
X-Gm-Gg: AZFdTZcnQN3Xm4aNObT5v+7+2kZuFrfsfD59bNm1ttZ05GFZSHW6ToULmiE5H1klPxp
	JH3FK41ajjKv8B5kGNnM11AqJvx+msdSlb8elVdnLZU7AxNCJlKT3JrD/+QqyuBuQrIjwic2wr0
	OO5TzLrAljkPT6iFmxhltMhE/VTGihLGA22ZhIkex1Q4oIrV+I82Mq/PzmOmKJl77q8LujUcf8L
	SfgdCYY+67e8N5mzbznk2psbXWPrngKL7cZrqCABIZnBRuu+dA4hHv83BlVHxM1X+5uKPKmPly7
	uwViAvdHkVCqbJlrebFzP45Qp7ElLk650etPm9h0A/JhKy2SeVqwRwJ7VY36a3YOcSuvBVzd93S
	MgJbN6D1qMYWavM5WvqZlE/WIycROsJGLQRA5y/ecFvkV4/biX3UWsfxHSjOuB7dPslWI2Bkjbi
	wdIsZgUoqJgVTMCt6Y21mDfaAhLy//wmx17v5vM8s15QCM5PqUFcqUww9+XNfkdLr8VGGhcDqEj
	2Xn2SrOEmXD+dD7NlGReSCUnqBBhwQ4sO7UG66RHvuj7dsuIg30fkgAsVj6uLmXVjW0ITSNMLdm
	DeBxGX+uG7MuRmhx3yFXqLHz9E6Zhowc55VB
X-Received: by 2002:a05:6000:2283:b0:4f1:510e:ae08 with SMTP id ffacd0b85a97d-4f1510eaf5dmr301167f8f.36.1798075749670;
        Wed, 23 Dec 2026 17:29:09 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm21244965f8f.31.2026.12.23.17.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:29:09 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH v2 0/8] HID: validate report size in raw_event callbacks
Date: Thu, 24 Dec 2026 01:29:00 +0000
Message-ID: <20261224012900.2455326-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261018220344.1987142-1-tristmd@gmail.com>
References: <20261018220344.1987142-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

Hi Jiri, Benjamin,

Friendly ping on this v2 series from October.  Any feedback or concerns?

Thanks,
Tristan
