Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790423;
	b=mKXbLP5QPQzkqm/EVYcScdlFaPeR5naw2ADmjx63LXf0SukJ3qxnL7OOKxlp4gxAdYF6
	 fukTE9yUeEzRPBGTkbLNhpWszjkms1M9ijgnmCNCjRXtZjoCoEsKdlB+I8suVQ/HK5q8O
	 G5g8gHkyZnBCoLjqicLBkZDSVuSN8ZwwFzft/B5CNz+KOG9SkEgIpwK8KAzA8D4hi95JW
	 BB6MXqccZNKNr2TrPdWG3VTSDfxUx8bmFb2eOsvhovZqfMgZ+l25Yuh9gO1B9tsQc+R1z
	 XDhE+d5MDZNWhfvvn3644C09a4jVjjXbwPKo9TxByhO7BQ0D1jPx3L8QxkPt6D+/wGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=YrZBS0NQxkf6Qe0HQ+oyilu4ZbqYW3HQLjaSHiMk9CQ=;
	b=YFmBVt3PmIrNU0grrMBumeBjv81+hqENFnyZGlhuUZaeZ8vFOUIfbJS6/ulgykVDLH1V
	 /FLr9SOGO9x5TjPDXNGGo/WkDzTtaJZXnLJ1m/tQQjDGB/z9zEqab3aQR8JCbl1DGzw6X
	 zm8rdCT3gLWZdVIZY53etCv/QAdK65fA90UwNENDpB6sveq9QcfkvMa8zMeoNHcTsHP9e
	 P5f/IbCudRpLsoBGH6N8tTTGMubDalHJhoe1kRnPdqZssGSoQRl4keU7TWBxpvzL0Izn2
	 ALel6lmc1SEmM3Z2SAXGj41JFHeGBSMJa3omSuGq77yh7EUATn6zzOH9FJp/A/6k01A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n7AY2xjI;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153D0606A31A
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 18:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 153D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n7AY2xjI
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bb5afa736so445022eec.1
        for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 10:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1797790422; x=1798395222; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YrZBS0NQxkf6Qe0HQ+oyilu4ZbqYW3HQLjaSHiMk9CQ=;
        b=n7AY2xjIC73tfWAZqbZt5w/kAIcCitUMPeiWjduQZu0CMhq+oSRaAra3p6cmKEtA0+
         Bm8jXsJubBB+Td7tGVVmlolyeDEK6OPQF+FydCVnEY1/25yD6y9zAuWDRma2Pmq0coI+
         2jmGatoExcaxY92Sd5lri/nt/TQHNOeKSg7yC2QrROa8oYmO2em/GX3ScrL5CjF9131p
         1wRM2xMsONLm7v0yAxKhAezMdCHtKOcXu/kkDtNhfronyzlQ9Mu/0XG+FyuUg5rD/rsQ
         1TNgg2j/HV9T5R52BRhUKy2DlK9kmru8oFrmjUCXI9MeV1VCQrBcljsj9T1k9E0hu9Oy
         MmiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790422; x=1798395222;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YrZBS0NQxkf6Qe0HQ+oyilu4ZbqYW3HQLjaSHiMk9CQ=;
        b=vGnujbqz+XiBetZpZpkcoK4kOskY/UF21AHyE7ZIwrbtol7zedflpxHGCIwMOznKB0
         tUtdppVJjuYncGicgYPMh0c4D12CVC5fsjUQyiQpH/HMQ+giZRud1jxjxR+eN1HGmtcT
         MbYxMJe5UZ/OrgI+tQiGKExYCTi38o3pTYJUi0/gFOb8wyTCp8mroOXWALsfY0ZhEDUz
         WEEIKH/Q6aotB06hOzqyVp4vRp1ZAmfT9JcBlXHyLhX/DhCn3YC6siaVOrZEkNER368y
         yiWr1QpSl/73BQGjkTQ4TttPaBmCLO6HJPJlZY2mt9im2XCoLLxAsQPlRDN9lUizLDPL
         SJZw==
X-Forwarded-Encrypted: i=1; AL+hErHmJVJiubMKrd3y8pcj0snC9DO2CaLvzGz0DsEDRX0lhkNvA2rZtP31CEISYMo+0ooGMvq2gKSXJiLiBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uExLIAuWtyN7seE3gh1p5uka6jvQfJBO7IcZpkG0UIbCgghXpUi
	sS2Fc4MbYYrpgJ24LszUbM4Kivkdm2KFydhd7ywqtdSnQKWL9YCdxM5BUa2o1L3RW2k=
X-Gm-Gg: AZFdTZcBOkClNA3su+u7jo3T6MqICk4yiUNSezb7sCewB9O9iCTmEM9OPzYELYT4j0X
	sX0hk4yc4H5DLgTLbeT/6CqJJ9DnljueY+uVWFwvXmWtDpuxn3SxScfzXHSh92TTm72Z74ZlE/i
	rQ3UcIOnCnuLtPKqRkPhm5GMXV5/T8v8btTszX2LQyedYoZAiP3NA0W+JpJOOasboMQbsWykKdk
	pep+7MVvDWo1beJEuHNXERlAGF13d4jziE+ShvHyaScP0JRwiDFQ8SorFbfjb85Hk4TICw3CwUg
	I+iG7nBqTcNkmlROPajVsg6TktZr8F3TNJJ0u/GwMx/+uyCvMsryH2Q1G9Fj7QUt81NLJVMKDyI
	9LwWX0Jneb3FzaxfkilA0sdk9zMMyMWgyBq1uK+ynfMYMnLjeQsttvf4+xZ3klzpCyecOSloe31
	/F3mrtgFGxLAnZys1JkXkstivk3eZW5Yt1c3ouNr8R7huSdAh1AtLYLQctyzvnUL6NLPy1fpjpP
	M1k0+jj/LcRtkVCZNWFDT6SkINunoc//CAZ8McXCYlqHkNZ3P3sOaLlQNaj8bKfaF/LaJq6w0is
	4L3ot84+aYkQErxzYXX7+xxEzSyol33A4onAhamDqqGNY4mOz+fIHngDlI2yoFa/HXovAbq+lWc
	WpIMQQZKtyZn+GRg+M5HIV/1iLQ3sgqZ1wQ==
X-Received: by 2002:a05:7300:7241:b0:38a:8823:f557 with SMTP id 5a478bee46e88-38a9a0a6875mr8717880eec.1.1797790421981;
        Sun, 20 Dec 2026 10:13:41 -0800 (PST)
Received: from [127.0.0.2] ([2400:4051:e0c3:e700:9032:18bc:ab35:53c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm18334666eec.12.2026.12.20.10.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:13:41 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Denis Benato <denis.benato@linux.dev>, Zhouwang Huang <honjow311@gmail.com>,
 Ana Veto <green.koala2979@fastmail.com>, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Mon, 21 Dec 2026 03:13:39 +0900
Message-ID: <179779041946.1965787.16935089807882098996@kenhou.net>
In-Reply-To:
 <CAFqHKTkjV5VU37Bs7BVU7h3=XQUV0vb_39+b9td4iOmWP1BTGw@mail.gmail.com>
References: <20261211082859.97967-1-kenhou@kenhou.net>
 <20261215182941.774873-1-derekjohn.clark@gmail.com>
 <20261216104519.1032985-1-kenhou@kenhou.net>
 <CAFqHKTn5PZ1D1oTKhNGAnVmoE9zi4WSarAEOFKmO4sJTdV2EWg@mail.gmail.com>
 <20261219155948.21434-1-kenhou@kenhou.net>
 <CAFqHKTkjV5VU37Bs7BVU7h3=XQUV0vb_39+b9td4iOmWP1BTGw@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 12:52:09PM -0800, Derek John Clark wrote:
> Hi Kenhou,
>
> Looks like you missed the message about be sending a v6. Not a problem
> but there may be some more churn. Trying to send today, but testing is
> slow. I'll let you know if v7 applies clean or not.
>
> Thanks,
> Derek

Hi Derek,

My bad, I missed your v6 note on the v5 thread. No worries about any
churn at all -- I'm happy to rebase as many times as needed once v6
lands. And sorry for the extra rebase cycle on your end, Ana!

Thanks,
Kenhou
