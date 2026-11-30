Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057236;
	b=HivGfl9ruG4NU04JaknhJI9fUPTXmu7kW4j3Kz+xcvI3JtXSr5ud8ftpHfPk5wJKrrUE
	 NxPr8y1mISAbpaA9Lc8d63ozVdf591qDcyMosSIGiFLE7VhQbk7pGKztR2YUwukDubtpR
	 H89D8A4SvfwKRUcnIEcZIT5cSSM/myKWPHRNoTq/GuN0jyLw/CDC4ZUN3oYKtmhTyv3pV
	 4qSYGavKxJAasvxl5u7ahBHuyZKJhusBik/FxsCyk9/h0n2y+kHNPHh6/uM/Znr+HHJWK
	 KUBKwe1sq93dM9ZFJazkjQ8mMLx+0jJC0POoXs4ojSWGW9HqXxMk+nMWjRXOHaikQGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057236;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Gm-Message-State:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=hAeuxN5yxOvZcDjvBN42i/8fK5dnFybaFmr7HC0ZTYg=;
	b=HNxKpev0WxvraWYtbucqOgPoWrLu/ovIzI8hNeKJvMbHxy8DRQERIcS8cV7XkbiCURsj
	 r92QOrDCQqrPP8WVJFVq6bE2NOm6okGjDFFWR+wUtAXgl5eOzRP65TJ3m7tNnFeOgg+P6
	 n6x3jrDncOSC6rnAPKrtem6+pqV78Q/4+0SRViz3vh/h4NssUjrJyuVZtG++K9qE6mRkc
	 I6n12JJ42ZCOA2uW/zoEo+RsEWXPoMIxghpBLTFbYrfx49WgwQcvturX/KFSuaRAW7K+Z
	 8ej0S+vvftLCsokrlf2HuOH4XVAjT3liZHWsN7+EaZNBSI4if4MZqQipbgd16qpc1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b="P0yOO+/6";
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32F9606A32E
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 16:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32F9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=P0yOO+/6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1796057225; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=hAeuxN5yxOvZcDjvBN42i/8fK5dnFybaFmr7HC0ZTYg=;
 b=P0yOO+/6Pphj6P18fToNwdtEU4sxjtw2t0W1KgZKwx2NUWfu0eC5uMj/kaggVH8sO8q0v
 SGAMnt31xxfIqPgSbet+zLLIDprndIn5oGmZNCSn/IMoNjE2er+peBWw6cp5J0mQrjHZR2C
 FprxMsE2A0qosEapLwyJzaP4oS7vAO//cIR99N5/QPDF79AF08yETSX0L1ixUp2loRQkbfj
 MkKPyoD5wi2Uaa0/41NsC1ms0BPehnHx4RdHQc6MoMTJVgd3rHyzVK8ACqMxnwUf5APoV2s
 nVYDQNtVzwBNTNjpAZE0bv2SxMm5zAbHGaz/gGX93bYmEBMytK0srGABmvRw==
Received: from [10.47.251.38] (helo=mail-pf1-f172.google.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.1)
	(envelope-from <sofia@schn.dev>)
	id 1xY4Wt-AIkwcC8qzs9-4N1W
	for linux-input@vger.kernel.org;
	Mon, 30 Nov 2026 16:47:03 +0000
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so5309115b3a.0
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 08:47:02 -0800 (PST)
X-Gm-Message-State: APuU4Z9+zlSSdx2CKOu5P9lhfkoI7qENIVFJV4FuqG9sDztR67y/rH/j
	qjYb0AKayg36+FUH/wt9toFWJAt5tY+e2+NZ17c4WsRFsFEgEYViBM9D0+6Zc4nvsktUJk96rjs
	NrCXsAojDd1ohnWOK07sljLG7Rfn2y2Q=
X-Received: by 2002:a05:6a00:8d92:b0:89a:5:92a0 with SMTP id
 d2e1a72fcca58-8c87d11ecdfmr33193560b3a.46.1796057222541; Mon, 30 Nov 2026
 08:47:02 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261022211357.223232-1-sofia@schn.dev>
In-Reply-To: <20261022211357.223232-1-sofia@schn.dev>
From: Sofia Schneider <sofia@schn.dev>
Date: Mon, 30 Nov 2026 13:46:51 -0300
X-Gmail-Original-Message-ID: <CAMoDTWhBwd1iqQ-w=omKu0msecXO1oActkAs9TGVQOu_hSEk2Q@mail.gmail.com>
X-Gm-Features: Aa3M54qBzdFsROqAIWV4GncuY1Mixj1PfGqRTDquq0fMS8iQPbGqZuZyXBrgwHg
Message-ID: <CAMoDTWhBwd1iqQ-w=omKu0msecXO1oActkAs9TGVQOu_hSEk2Q@mail.gmail.com>
Subject: Re: [PATCH v6] HID: hp: Add support for HyperX headset devices
To: jkosina@suse.com, bentiss@kernel.org, Jiri Kosina <jikos@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sJ5gRE6pit
X-smtpcorp-track: bT6vvQRvSsWk.O4daz3rWm515.FFT3Sg_5Dvy

Hi Benjamin, Jiri,

On Thu, Oct 22, 2026 at 6:14=E2=80=AFPM Sofia Schneider <sofia@schn.dev> wr=
ote:
>
> Introduce a HID driver for HyperX Cloud III Wireless headsets,
> supporting battery reporting and connection status.
>
> Tested with a HyperX Cloud III Wireless only, for lack of
> other testable devices.

Gentle ping on v6 of this patch. It still applies cleanly on top of
current hid/for-next. Let me know if any further changes are needed.

Thanks,
Sofia
