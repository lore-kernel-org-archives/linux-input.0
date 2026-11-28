Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795899540;
	b=OEnOJ8D0aU9BQh89IwHrAdsyjxQ+dklSNVFhyg8CR++GceKEaCVDNujALf5kBTl5UseJ
	 EEJWmMoJmBfFkpdHDo2wOc9GzLjQxMCm4jKyiv+dtKQLAfOBE+F/TuxLwUnhww5PNN1vv
	 TtY1LtcHOj0aXs2c1eG/FEQK62AxJZDyrA6DLJcImkVVi7FD1E9qsX7wXaiDwAeR5BQoE
	 mc/m6jQXEP/igEFGjk6lLREhpG+mnWe/+zGVyQY9U/7RbgsnP8/xHerJ6ydl6rQZJAfMr
	 BHiqVsMEPG+ItnkOYwU67/d1D7N/rBjvs7n6qcsNdBD0AsqJRA14OggBK/h4Lka2mBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899540;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:User-Agent:
	 References:In-Reply-To:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=swqkilnPBv8LTaixY1a5xNnbkKL2bST10HmVS6vAoF0=;
	b=vsPE4VOrh+1CPIOjOpY4xU5KZblQlmdQLZTTGtOka/zanHk94T+yvo/i3Xyk7VQyHRVB
	 qp1COZXQ4OcU9VKM6ELqMnwaqgodpQTn3zeDvzKHjpsFjOvogy5U2xxtLwDy0niNlTA6l
	 U/Zofp0mnE3Mp8bpZk+7hfCzvRgAJtt4pXOft8x8ViG03ZlvAK92CTxvXe5HbVljpIDZ1
	 /MdDR4T9RNPTxEvYHDXe+KCWaGfi6GtOFbouTgqKhMWgRgGSFyT0w9jkWIbPbaGaDi6Us
	 Kb0EK7UOuL5UVColKzBOXSz24Yl3LahlQExMRjAd7B/iMVJfhG919DljVMpKo/yZahQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=postmarketos.org;
	spf=pass smtp.mailfrom=postmarketos.org;
	dkim=pass header.d=postmarketos.org header.i=@postmarketos.org header.a=rsa-sha256 header.s=key1 header.b=P3Ao12PQ;
	arc=none smtp.remote-ip=95.215.58.127
Received: from mta1.migadu.com (out-127.mta1.migadu.com [95.215.58.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004FD606A31C
	for <linux-input@vger.kernel.org>; Sat, 28 Nov 2026 20:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 004FD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=postmarketos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=postmarketos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=postmarketos.org header.i=@postmarketos.org header.a=rsa-sha256 header.s=key1 header.b=P3Ao12PQ
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=swqkilnPBv8LTaixY1a5xNnbkKL2bST10HmVS6vAoF0=;
 c=simple/simple; d=postmarketos.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795899537; v=1; x=1796504337;
 b=P3Ao12PQz57RYVd1/cr5bgQSVKj7tTu2Kjzkykfx61x1gauWe49FBUhsslQj9ObjEgVyoqAR
 /YyscpaG1du4GqYnXQ4A3mLH4vXf4GEYzrIaBMZwPo6FtgfdtGkNUhqF/AXW/S7di0lQsjx8a7l
 nzLtNOeJmA7FrInkqQqURIDfBOSEE5wV4f4ykw3/YlsMchux1NTcuJmlE0UYu9REBEmSEtTekMg
 cE/QT/eX9lWtKAY6YKD4yeH9WlvEAlXjo1pQfGLeKGb5IzxPsT1S2impQulNqUnOiDo9VrxjjC4
 PUMad6IouHaYTqvMDa0fVgEwTdsbYK6sOs0u9JpbzoB5Q==
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id db0d9ad53f6f7032;
	Sat, 28 Nov 2026 20:58:56 +0000
X-Mizu-Trace-ID: db0d9ad53f6f7032
X-Migadu-Flow: FLOW_OUT
Date: Sat, 28 Nov 2026 20:58:09 +0000
From: Ferass El Hafidi <funderscore@postmarketos.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Hans de Goede <hansg@kernel.org>, David Heidelberg <david@ixit.cz>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Val Packett <val@packett.cool>, Hendrik Noack <hendrik-noack@gmx.de>, Ferass El Hafidi <funderscore@postmarketos.org>, Sasha Finkelstein <fnkl.kernel@gmail.com>, Jeff LaBundy <jeff@labundy.com>, linux-input@vger.kernel.org, asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] Input: wacom_w9000 - rely on touchscreen_parse_properties() for resolution
User-Agent: meli/0.8.13
References: <20261103044708.2461481-1-dmitry.torokhov@gmail.com> <20261103044708.2461481-3-dmitry.torokhov@gmail.com>
In-Reply-To: <20261103044708.2461481-3-dmitry.torokhov@gmail.com>
Message-ID: <tp8cy3.3dx4chclbanza@postmarketos.org>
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
Content-Type: text/plain; charset=utf-8; format=flowed

On Tue, 03 Nov 2026 04:47, Dmitry Torokhov <dmitry.torokhov@gmail.com> wrote:
>The input core's touchscreen_parse_properties() helper now parses the
>touchscreen-x-mm and touchscreen-y-mm properties and calculates axis
>resolution in units per millimeter automatically, including handling
>axis swapping.
>
>Rely on touchscreen_parse_properties() to configure axis resolutions and
>remove the manual property parsing and resolution assignment block in
>wacom_w9000_probe(), along with the now-unused local variable.
>
>Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
>---
> drivers/input/touchscreen/wacom_w9000.c | 10 ----------
> 1 file changed, 10 deletions(-)
>

Acked-by: Ferass El Hafidi <funderscore@postmarketos.org>

Best regards,
Ferass
