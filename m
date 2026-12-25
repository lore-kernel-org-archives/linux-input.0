Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.84.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230951;
	b=kLEOtzt/EezquvjVORZn/t2Poq19gh47dcu9h6krFWQGUqCNpoa08rdxGPTJnfrIGBPq
	 Bpw2f3boPefpM86KOk74tCxm8BAXIN2GQ6TaB06+iqApcOcA50Pnsv49k6gc2AmZzgk03
	 jnF4SMfvDMm0Crm3Gsaw9oqvedvtWebPoLOQfLtWPgTPGb5Pf5H9c8QjCespuezu6SCTQ
	 zQnRe+Lk31XycUP2p16EJjFfFZYpIXvlZMqUW+yOp4J4BIG+Nfo9b1AliOEOQf0SlIifJ
	 RXOfAJLe7f2GJFEZWLQaO4Ak8jWt3DbzmmtJ5YVZ+TrWq2P0KU3SXcJk1iedpSKTNcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230951;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-JNJ:X-Apple-Category-Label;
	bh=OAyHcrB/xy/bFNg2hpftHXVsC2XhQK6bTdsfdXR6Lx0=;
	b=Nejd1ChGa+dXnmuSbavwHPnoSqRl0UZf85TYNZT/dc0UXThhzs/3RMyuY/peYlODDRv5
	 Be5ddnXZxfUrWyrMS71fp1oJSVIJi5DRWnIyLk/Q6JXc1ul9Why7dfv89jWR8Y5yXsKfc
	 XRhlr+v29zWEdGnlvHCaq1v8PrLA8Q+5JDwOUD5PfXVyi+UGuV3Qht8PtEUK1NQfXklzp
	 6xK0kTkecdUvH8FkfyaUr4n3iswd39RPHut8w3WDzbKebyjZ3uDWdf5QReAabM2PtlPiA
	 T4av50iNaisnfDpStZNF3FF1CiYAmKbaEt8MnixoO6Qde72vyAE74dWMhT2TK7ex3Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=lCyixAaW;
	arc=none smtp.remote-ip=57.103.84.161
Received: from outbound.qs.icloud.com (qs-2007c-snip4-11.eps.apple.com [57.103.84.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA90C606A31F
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 20:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA90C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=lCyixAaW
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-10-percent-0 (Postfix) with ESMTPS id 8915730002CA;
	Fri, 25 Dec 2026 20:35:45 +0000 (UTC)
X-ICL-RepId: 01a2aeea-ae99-7418-99c3-e4b85c9a4f36
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798230949; x=1829766949; bh=OAyHcrB/xy/bFNg2hpftHXVsC2XhQK6bTdsfdXR6Lx0=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=lCyixAaWYojSyyPsGY3CBfkXncA09Rd0ngygMk6aMN4CFOdGcImMdG6tRcrXiiELUc9YhJPJmpYbldEXPAbJz90FDBg8A8utjQ80doUKIf43UnoshXCeS9YEn9npeUfc77sxvpw6YNrv/JLOT6DhIx5fI4+U82zdBMhZy4eC80H4NHLj1MHNz30AVajOS9qwM8jkvav5BI5Z/fNHrH5qNPif/PdY/z/UzM2Mm1s8GwZv7m/JZcbwMxUY511uXN003JuXIXty7U0jd95iyD5sCw8pNtc8449FurjLUjrsQ5WuZCbojb6HEmL8kzfJCVFSBSIe9FGtoGmaNEQpVB0MVQ==
Received: from komputa (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-10-percent-0 (Postfix) with ESMTPSA id C20CB30004D6;
	Fri, 25 Dec 2026 20:35:43 +0000 (UTC)
From: Cristian Mazzotta <cmmazzo@icloud.com>
To: i@rong.moe
Cc: aczubak@google.com,
	aer@tuxedocomputers.com,
	bentiss@kernel.org,
	ciro.pedrini@gmail.com,
	cmmazzo@icloud.com,
	dmitry.torokhov@gmail.com,
	jikos@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rydberg@bitmath.org
Subject: Re: On the hid-lamparray design
Date: Fri, 25 Dec 2026 14:35:42 -0600
Message-ID: <20261225203542.25146-1-cmmazzo@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <202b4e6fc00c89180490f1125e68fb838649f9f4.camel@rong.moe>
References: <202b4e6fc00c89180490f1125e68fb838649f9f4.camel@rong.moe>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA4MiBTYWx0ZWRfXxGUzwh7PYa0b
 tNm1XiaxbVs2j9CMnYll+kvq+cqAv7sxbFaiErBng0dl/P4e1KklCkcJTng053KyVD0tGgXyaK3
 AxYm/eHnydlTf+mYqGpcNNalOuzBMlrPww0n2g/6t2mnKdq14A04i6NEeohwCANgSC0Uu+PNW0N
 I52132KgZAfshCjbPze3wSD0pWIcZ1A0dt0EtQzR5DSl7YsU+9ODijT4nO86iZg9btj/uyzY9CT
 D1M//+kqeOAhUnF5LYvWe29SqsL6bZfVcG0u1iqjsM8v/2ieLv1/oh5kXq7s8JbFWcSMzG/DKD8
 GHN8oFRJuNAjnaXJSdd9S3V1y7E9SuufRBXGOpHEYky/C7ls8EyltpfcvvN6gk=
X-Authority-Info-Out: v=2.4 cv=PalqFShd c=1 sm=1 tr=0 ts=6b2ed3a3
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=zMoZyIPnO1cA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Lz8lNifEoAKVmCoaIBl5:22
 a=zaE7u2tvhngv6054aE9a:22 a=NEAV23lmAAAA:8 a=Pu-IToxG9kI35xGk_uwA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA4MiBTYWx0ZWRfXwIeML/dCKG2D
 7a62d0tOtd7ZXuhO0PnKlPeIOfvohVLXa0OU3wczsgn8laTelXMx6w874SDTb3DTsgsAO/0/RaG
 jPsdutVtIuQdZrVdSe8LcjsCjjCC8Fs=
X-Proofpoint-ORIG-GUID: dBxatyce6juQvnoRe3-xdnhsTTcsR0SI
X-Proofpoint-GUID: dBxatyce6juQvnoRe3-xdnhsTTcsR0SI
X-JNJ: AAAAAAABdpV4VCG9FyBjzIdvLyGE1DikYA61UnGnTQvSF08Ncd+EeiFHwJfA7qX3kduVCb
 0CaZ0gdkwGp6MPAjf+QgXVCnhxVEAJEZgcqXJSdOTn9qk/6QaACzYApun/x7IiXUxsUDTP
 4BoHApGKfX9FxToUhD6ZpxmeOFmEK7GYn555s7gV60c6JPgcXPGmDdqszSHZt8FtMs4Yp/
 PintMvw0orl/k+ZdEtZKwL4tXVOBEQwf9P1BSrIWEiefT0LNupoN/hnMesREKDsXqIeKQA
 VilY2lT3bYjY9PCICFeTv+MNNmmUItT6e7Ftl8pWeqOQjQ6H13LR4Fy62S3HhO/tI8N2GY
 Hc+1OOCA8w/mbk5W2yZ+I/4LV4I17Ygjq0/GuKH8qqU4+93wCUW4tK5uVnUCjVoRUY3RqB
 ajjZD2ULyULQiXA30TIbWr3eOLxfCBYCSXjiQ9UDvCFHcpgyjpJX+8/GVdm/3FBWnQDqm4
 tYkdDiE2NAqWicj4sG7/3fiEpgZDqQUzmfRZ7otJryMQqfB94o/pChGrTErEbUy5BnGlW/
 QVnj7S1HChS6EOPzW0aAj25PjhAmKorhMqmWda++UJ3G0Jr/NG0hhw+uESVbjZk6VH2FFB
 zZLepi0Z4sHady0ogwU//J4rcvEX+8I2rQFkMQ2W3O8VVKm+0j+B8iLxacPm3CEAGVESux
 FQUCuEvifGr1qRbWFSvSOfVbzDKwBFGfAAEzUs4gLVi0BhXuA2fb4TsxA4PUUlqjV7OiO2
 ue+9SOx5wuSlAByhk33AyCYN4LkhnmtytN2nXzNtXzCi8pg4TjiC6/w4L8J/kCYwcPlyAA
 B+Hdwf6PRY3cV5LiUmw2FjWNkfUclCNDQ3WP0YS25/HOP09GowWSHhvkHtMYkda+D/Iii6
 /rDtd6jB+PDqIykp0AP5xT22FuO5r9gvf8UFnX5vF2GML5fs70WgHRDNWohHjY3r3kSGBm
 JB4DCCbkGf6U6QzCKd87Nt6d4HNSHfxnsVRBjRJBu+0Xmb9ENX44LwSt8W/XOr3Mzf3L3y
 o9/5ViWS0iKED2pO2EE2oE7Enhvbz41d81MgOg+OgOC89rWsH7kNhCdiEgsTqEeaqnBQqW
 E/txRbi2nft/EZM7nbosouQhqGif4SEEtognoE3iWOWn/ld7jLP3NgfpBPnZDhiimEgex5
 G1g9WQY1h+cHZJRV9omqw6DnF2PrgcLaMVQLvKcdw4+dIxWl5gXnOs9sU2Ga7ArHp6QyOr
 0AFzjVgSmFywKqA6QPjMwBjDOMwJEWoOP1LVLochCJVLX+FCQDOiv0XCGgwqlIbvQ8uxHQ
 xnT6jnSoV3GEbyI8Y62yF7B9UKyFPDGOIUanbD
X-Apple-Category-Label: MTAwOTY2NDY3NDc6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Hello Rong,

I hope you're having a wonderful holiday season. I have just pushed
my branch (multi-collection-wrapper) which has the hook and wrapper,
which gets my keyboard and both ENE zones working!!

Link here:
https://github.com/BoiledEggs18/linux/tree/multi-collection-wrapper

I tested both zones on my ENE controller to work independently,
unbind properly, and keep different autonomous mode states, all while
keeping my keyboard working as expected. I also tested with KASAN and
lockdep on.

This took me a little longer than I would've wanted, but I noticed a
couple of other things regarding this driver, on top of my device being
extraordinarily quirky -- I literally found about 6 other, unrelated,
things that can become another kernel contribution because my device is
just odd.

I found a bug with the autonomous mode, if someone writes a color
through the sysfs while an hidraw program keeps the lamp in autonomous
mode, the trigger will read none, but the hardware stays autonomous.
After release, new colors are ignored until lamparray-autonomous and
then none gets written.

How should we handle that?

Then there were also 2 small bugs I noticed that I left alone:
 - The multi update loop uses s <= count, so it reads one too many
 - And the range update limits idx_end to lamp_count instead of
   lamp_count - 1, so it can write past the end of lamps.

I can send fixes for both if you'd like.

The branch still has my heap-allocated bitmap. I know you preffered a
smaller MAX_LAMP_COUNT, so what do you think it should be?

I'd also want to work on suspend handling next, if thats fine with you.
The lamps stay lit during s2idle, and on my laptop, that's 12.35W at
the charger compared to the 2.84W with every zone blanked (measured on
my older multi-zone branch). AFAIK, plugins don't have suspend/resume
callbacks right now, so would you want those added to the plugin
framework, or handled somewhere else?

Happy holidays,
Cristian Mazzotta
