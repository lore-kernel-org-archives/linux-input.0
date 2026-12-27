Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394755;
	b=kxKWPXVD99VP9Sq6SAQC0r7gqG1WNglc05NF2X2oRhCQuOGq2MSW1gLXdE/6aW9KGgNV
	 mnjJO3R5oA5/CBzo+x1e0/zWeKtZWfOI9JA/cP/lPiqjI5FBwmms6IfC5Te8x/nuR2LyT
	 /DZ13B7p4D1UfYylKlwB571ndgZ6XgW1COFM9Rx7qxITKsLNph6JBVnOJ/c8YUiynMVLg
	 M1ehGd/m+0pPHQYw7PlggEelnXlEmx2rSSVnaiE0PnsqT7yIHYlioGb4oTAeWL1JIhZEc
	 +1fKcuWCnQBuKukpxLk2ucXXnGqcibgJbwtOPlKfQsYx94GuAobzJkVj2mmPChURVTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8juFzmKS4HvLNPoaNLcA9j8gBJrSAQn5G6yp2aGeLKQ=;
	b=cTWbEYUNesRDJrywagU8Es6/fSUWFKbRjMy/UnhwL2N94EYdaJIhdL+QbT/oXcblIUuc
	 tIQbQfVUW26i+gI7rKR27pGgvc0wZWvG4vHoaqofYByrPDEm64zKMNtFuCh/zNqgMBRbM
	 nbLfU0vEiLd+uS/7buGICIZo5Ofkq/x6T76UJM3Gzwb4LAJ82t2EjLIyk2sl1CEZyPvvl
	 cNPYV/YokftMOkoSYPMaYmq3Q+MeoINepoOxC6NHyh8uI+3ovHPn7tW5jjcJR2EsClRVc
	 18wXqcr/PoNJQzCdZvSlHgUD/HjyGsZsbJ1Uj5RI07og/U5GDgQZ4NcsV2LNGkKVSNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJ0mzcBF;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58FF606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 18:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJ0mzcBF
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so2477084a12.3
        for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 10:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394754; x=1798999554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8juFzmKS4HvLNPoaNLcA9j8gBJrSAQn5G6yp2aGeLKQ=;
        b=kJ0mzcBF1UhcE+BF8baxNI0S+zOrzYeLbKQkO/5xgka25738ZjGy9sAyQCo1ThCirL
         DDJ1tz7h7lbAAC5xBOoBWU91MmFXyNKTs40BAFA/Fni9gsLWdVV9y0Vs42Qyzhj0tXXH
         gDo3pVrZizYCx4T+UtiNem+4id3B59T5MMWB2vXebffstwfX9M7h3IG58iPVSfhvKQIQ
         vCoeVu9DSs+t43SOuPAA4n2FjmplPNnKBXzd2D2TdJQCImJa0rLivW1txuFKTR9OUKpB
         zGwmN7ocp9Gf1SdRq3f+VYn4vUm9DE/EOeah7gkocz0Y0USec4AG9+xFpqKBed84Yw+B
         X3/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394754; x=1798999554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8juFzmKS4HvLNPoaNLcA9j8gBJrSAQn5G6yp2aGeLKQ=;
        b=yFN6BZO7W79IK74IYpRvfAZsyZMBZmhmwvPBTFiX7sKZbVEysvylR5TScxPpyPdBvF
         MXnmbt9deZG30+bLw87yE5EJl8rkHKas3XxzDRhGeVvKpUlwYyE66TkQukJxB3w/7rRf
         30bmF8WJX26wYqLBcO3HtME/6+YKAWO+vplASYs5Q1DsNno/SXHgKOgliUZu+7AL/UI8
         cg8hNSiOB5waAOXn10lf78IopZ25g317F5oetlz8tvZZ6xlwh+DlUUeJfdNJDTI4f8xy
         wsw7yHMCdU3NzE8xaRbSNZzjdCz8iagV69W1MM7zTUeFuRv+y4pJ3DkwK8eahXOfMfQ6
         nJpQ==
X-Gm-Message-State: AB4q+uF/alvdYrL7WFcVdlezA/klvZxC7nBVcBYYYb5RYy7yhdaibCku
	CwK1oTVU+tnWBoGtcCsokTaZYBXecBgID186F0ZIsSNm/ppm5Ir0habBxfG9+3kJFKw=
X-Gm-Gg: AZFdTZdwb7qgdkJAM21ans5aBbCi6blvNvIahvE7H3rbx8qx11naM1mrL1a3T14o78J
	e3i4+beuNtn+WUFgeXALHa5raUV7VrJCrQOYgs0KUg/s2Cb3lSX9OdRfFSofxS/6lcKtqf9HWYZ
	9Vxi+50XW6gCPZNDe2HSwFLd8MhcJiOk3aVl9PqnofVDhC5J2APa2gsdWh0Gn0MceGa+iz4Zj/b
	DiJDphralZxdNL9g4dOc2ZG9tOnZkHauvFkmNGlS/6BLTC9GiEpyvFBJLfVRvoaGbZ7SfmWzFe4
	OsIG85QF/t/cuv6CAhkUqL9PW61ivaPFn+57BItj+U347Hl/jeREnSupJWAgQWrQJfsUii4VUcw
	/ZnMBWuqNQyxwMDJm5tQ1HyWjR+2tp3pisEyyyb0a9NokF3cFkiDB4BXBQ1IfaS/mvvp3jMb44q
	C1h1fkQgVNBc5tWbBsgwGZAXkDYQ8SD98fbX1XyjfbiDDWuCsYd8MX1e0NvGcxNY5Oq3d2ifqEz
	cAQNsR0Z4UqJD8jGqu+//MDoJGF8uxemv/vWmFV9T18V5RiSmEIERyqKggT8Y10swZxr/03wQyp
	pO7N5OPStVhfKXbO5QBhuOJjC+16skE27aCgAsxuKtTvqOhFJmlZU2gP0eHcro60rSPPItCiNzf
	1ECexZAi9z2CwntMNUIjm53vZkxlt+vccdGU=
X-Received: by 2002:a05:6a20:94cb:b0:42e:5291:1273 with SMTP id adf61e73a8af0-430ddd0a516mr16581040637.69.1798394753580;
        Sun, 27 Dec 2026 10:05:53 -0800 (PST)
Received: from [198.18.0.1] (ec2-18-178-30-16.ap-northeast-1.compute.amazonaws.com. [18.178.30.16])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm18579613a12.6.2026.12.27.10.05.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 10:05:53 -0800 (PST)
Message-ID: <5dccb0fa-62b6-4284-b655-52d47c4affa1@gmail.com>
Date: Mon, 28 Dec 2026 02:05:50 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Input: xpad - add support for GameSir G7 Pro dongle in
 Xbox mode
To: Alexander Gollings <levirootsmanuva2@gmail.com>, dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261115135814.34031-1-levirootsmanuva2@gmail.com>
Content-Language: en-US
From: Edward <1971701189a@gmail.com>
In-Reply-To: <20261115135814.34031-1-levirootsmanuva2@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alexander,

I tested this patch with G7 Pro dongle and T4 Kaleid,
both enumerating as 3537:1004.

Both controllers work correctly, including the G7 Pro Share button.

Tested-by: Edward Leung <1971701189a@gmail.com>
