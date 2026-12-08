Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699218;
	b=PnOxgjB5WKumYpkejdZ2Ww84sp5ySfS7d/CWmUXoPoMTUNQ3WqpdaAdEu53/DuTrg9JO
	 OsDfyKu4dnFrtN217JRhwxsq9G/WbyUNdzcthtx7jgFnnvfmdJzXqCI8irdAh1ki30wkL
	 R4tbGP6VEfY1CAQMfSo4Nca5eJZLCbJpJXbjiV7djz02LYo2WFgfgq0uzilr8CRq71sG5
	 LAA/tDYARDzaKfXWDRiHqBTfOE2szE8Mm73gzWgzF+FYPAMgj2BuuaTlGEh952RP60o8m
	 7dJlcZafvtk/4RVJDsE/eMYK2mRXsF005UuP9fE3eq4rJmCQmF0xBkAwGY7F0mgQSVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699218;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=kNGkiXTj3rJDRdpnoC+LzmXspQ8l9sSOnr3cR7/fnB4=;
	b=spXgZUOxYgOGvi04LsK42ObBkcOXZbhxv+T2aqJ1uXQaqnGNhOvsNsSL2hKy+HpCCF9j
	 bKdjCLDDSr9Uqr2vT890VvLZoexj14JsrVhnkcnmXf5XTB0+sloBlUP+1XChOHrXWHiav
	 HWpTFVLwolMDZ6FATZ9fyBcwXYDDKQCDIa4itBnVMn7eVJ9ko4fHLDWZ2cJ113N1rlMAu
	 od1LI5J/sb4m4uFgowPuMzz3NZfjkGeFPuKmZTSZk5IiXLPfq+JYm1zXxb9oFIW/F7olm
	 manirQcDVBNw4k0R/DGVUQcA3KYJxRO991qTlwb+FbrSxaZOcYwGL//QJ+yvWO6XHaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pinetinc.com;
	spf=pass smtp.mailfrom=pinetinc.com;
	dkim=pass header.d=pinetinc.com header.i=@pinetinc.com header.a=rsa-sha256 header.s=fm3 header.b=N9BfNyD3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=12cwDgV2;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AB8606A31D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 03:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4AB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pinetinc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pinetinc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pinetinc.com header.i=@pinetinc.com header.a=rsa-sha256 header.s=fm3 header.b=N9BfNyD3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=12cwDgV2
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id 01E76EC01A2
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 22:06:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-11.internal (MEProxy); Mon, 07 Dec 2026 22:06:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pinetinc.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796699216; x=
	1796785616; bh=kNGkiXTj3rJDRdpnoC+LzmXspQ8l9sSOnr3cR7/fnB4=; b=N
	9BfNyD3YsVpTw3BR5lkb9fyYKUcZ5ZQDFZpXPSAnmmvAWFzJj02EQ1blAxlcUvdi
	Zx2qjDt172TyxSEbvz9+k6LjiaaGtkjrjnolvTSdfPLPjGLenN4qN+cA2XK1mxCv
	7xitliseON9K1NVMTGIoN0hbnIpcnJhKCqwXIfKgT9xD6LoOOgZNg0rC6uScIrBj
	mKEBk8qf6z3kHwZcg5Ylmo/Et0HTP7XMnGMb9GdoIG58Enr17NYmsTWu4KFGvKNc
	zDzyZAoMcxARUDuMqpmwKWQALilHkPw/0s+qT+OHZ0DrYFw/yL5E0sOJVYodcTHd
	leQrz+4HGCsVMfLwpoklQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796699216; x=1796785616; bh=k
	NGkiXTj3rJDRdpnoC+LzmXspQ8l9sSOnr3cR7/fnB4=; b=12cwDgV2xtbrfvUge
	LlJ3ZSx8/mgBwjanytQXnJ6HINMvqYwZEV5T/32BKqi3K99XM/9zc3UqMoXTBbtw
	Oeg/Ylzchlpb4Bj5ooV7de1TWP++rt3Gt4DRoeJWIjmhDMZ8lFWA5kIFTnu3u3TI
	RVj/Cx5BXUDPnKh7ym2k4kg5sQ2fiLCcRSh66K0aDRWFawVr4NihaOFjDjCYVWjs
	uo0gREeyQvMkokxyDQoBhgDtLDD3K5woiPhXLnegqSwRCMQ3lgjLjsyFJDVq2VZX
	pT4P/vdqJJvMjTU3tGL0+bgWBudwcE/4Rr5s2EcV/pXNST9tp48157t4hMg6Nd1j
	T8LAA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pinetinc.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796699216; d=pinetinc.com;
	mf=PGh1Z29AcGluZXRpbmMuY29tPg==;
	rt=PGxpbnV4LWlucHV0QHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:EynOiZhYWdLuV1IszeMEp4KVtwpZD8C2zNuFIjIPxlZ62Y/
	IiA3J/j6zpL0jhoBQrvg3S2WKtrO611vkJU/3AV2Tu3zUTTt0dyCaifuZ2mb23w9
	wgTe1KCy4hYBnvipjpof20m81IzzYKZb5quZx9fCzHDhyPJQDji+O/zwDxsOakFu
	bLghrDAGcDKQIk38LUJW68Bqd4HeTszAgG/ZOddaEBTpLAvsJcmXW8gi4a7OIDgi
	b9uyaaTio9VU21nKAOeleC+U26cy3Ofad8ti12lPtEEv5u5SPPPT4buA2a5TPS2o
	0qcBXR4oP6DlzXdYC3uOSo1ln3AevTz25lBwCjA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wlmfDB5ERDgKLQuiH3lXoF5NPhaJQIWoOvdpdC5SFRo=:CnAXI92oxZMW8+ds1WiA97jkmO6NbpXQDTTkTcKgMx0=;
X-ME-Sender: <xms:UHQXa80WNkHmd1wiAImB_vXYv1BC2qO9r-ZHAxJ5GD0g2t1GCZOLXQ>
    <xme:UHQXa3xRL7ZB829I-T8s6QMF7-NmjDu2D3n0uy1lvdif10jJDe4GR1ZRMxxGX7JiX
    RqV3-1ozii_bhr86rU4vuojYHLNvyHFa0dN8w5X9GOa64Jh2R2J>
X-ME-Received: <xmr:UHQXazHuXwPjYgXShD0tR3MTizOsQcsnEXnGnIlr6sE9pgbmt6RFiUfg1wEYJ-_A7ILojPedvm9zW7tP1JiCwxhUiqdmlurbtFuWxginiaUrXnIkTHfMBlEa2EDTDNHvQ1xY-wi9KL7hdkqU>
X-ME-Proxy-Cause: dmFkZTGhLqDLJ2TcvnG1KGpD5k+vYU/zErw4F73XGkuNznC+JFddelnFC4oQLT9oBTz5aI
    WLUUmuTSmvptWMQGUNG+UH125+JFRx+piWzltzvFiZPkgOryz88bjdtdnKz/RpFLkx+elq
    CQL/GER+nH7FjLcxi99W/uTDNFJ+accsdZRPH1qFhKbxZw7v9wy3yI922fgz5gmsC9fCPa
    9OIytEjjy9DFLvOLSsXkt1E+J55MOiPyEtCZqoC06Uc5Jx/zeNm1zXxWG+bNFBfobg3o5P
    HQ+iYxDkp8NMEK2g5lMGrzLjdksyZdPDFO1ww6nO+sFDli1DK6LsFC6hA0QVSo6GFCalTM
    +vv/onzYImTIIcxXxxC/Qg24YzHfeWg5GBqfrx9QGKJdYxngrIJUGr/G3aDc4pfhOaBE+E
    7LQMpZ/N3DW7oC4pW3MJmMSqOTORmIzvLief0SneBKqcoOaB/PvmxthmK/K8m1jKecuFhG
    KQCV5qHM1DezpDSVMzo3dBEhQLHWU2vrTDyI2diInRH7mDfC2fAWczi+s9LWAa4zrKZQwF
    iR+MUE/DrBsQUD/iguujFuCrBEdjl5ggE1Iyumup4Uu5y+xc42h0ZB0RKNuTlr6Ib9mMl0
    CFDgZuiSt4PUnl4Zgto5mt00cz0BLjxGqYh6LXBmQoMqBMXGGXeYjrtF1xVg
X-ME-Proxy: <xmx:UHQXa6bQUQVpohwYZupv6wk8Wa26VvwkLnlBpTD-HXU_A05ilLow3Q>
    <xmx:UHQXa1BWLYa-Fg19HN-OLgTBrV62dcznRij-1uRBTuLh7BXE7uN9gQ>
    <xmx:UHQXaymbAl2FUR9cRje-tdDqKpT_kXCMjVCcIurq5L9uGMGVLASZ-w>
    <xmx:UHQXa2yk2xzkZrM9QNTocwuyg8C0k8vabMtZaYQ-6-x-CReAFBUfbg>
    <xmx:UHQXa0qK3FZCcNlYRpkmlfgYErZFyD4l5V7ZWzq6PsqD6wLnTH_Y8hpC>
Feedback-ID: i21984386:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 22:06:56 -0500 (EST)
From: Hugo Pinet <hugo@pinetinc.com>
To: spita90@gmail.com
Cc: bentiss@kernel.org,
	dmitry.torokhov@gmail.com,
	jikos@kernel.org,
	lains@riseup.net,
	linux-input@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] HID: logitech-hidpp: fix G920 force feedback init timing out
Date: Mon,  7 Dec 2026 22:06:50 -0500
Message-ID: <20261208030650.16645-1-hugo@pinetinc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130141337.14283-1-spita90@gmail.com>
References: <20261130141337.14283-1-spita90@gmail.com>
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

On Mon, 30 Nov 2026 15:13:06 +0100, Andrea Spitaleri wrote:
> Since commit 544315e40172 ("HID: logitech-hidpp: move FF initialization
> to .input_configured()"), the force feedback of the G920 (and of the
> G923 for Xbox, which shares its class) no longer initializes:

Same here with a G923 for Xbox (046d:c26e) on 7.3.7 (Arch Linux). With
the stock module, the probe stalls for about 16 seconds and ends with:

  logitech-hidpp-device 0003:046D:C26E.0009: Unable to initialize force feedback support, errno -110

With this patch applied on top of 7.3.7, the wheel probes in about
150 ms, logs "Force feedback support loaded (firmware release 1)", and
force feedback works again (checked with fftest).

Tested-by: Hugo Pinet <hugo@pinetinc.com>
