Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798219568;
	b=x73JCruGgdB5IVwhz0pG+iskcdaKavsmUrqnv3/zIXgTwTcbjXwKMt3zUdenqOqi1iFM
	 yV237TGOw1JAGWuxfx6GL9mYM4x3dvePtmZ2WO0F4qdD0GwU0Cs6t2YLvEErUB/TqphL6
	 hwN590ISQLRUbgBvEVrOyZk+pJuDYanNgEQiZBs0gW9gglePYx1g4I5azbIOUka7cphbR
	 FmlhDO2KCUtLRvbyFRHJJAAjsCPp4Yr+X6e8VGEZxEfROx0VpTT1SLiiGVnpFspbIDngx
	 g+0yxziv2Af6dLhFxdyQCKlKs/eJKG8n3cFdeSD9Gmqb0aoJBeKmqWjRGO+5QJilfrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219568;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=EcAL34G6GVfgy1uprqaHegPYcJdo6n2sFhZDDHFmjS8=;
	b=MFx6BCLtraCYfNMVMayUqrkWLr7KvQiDJ9UoJ0/StuxK68R4A95Ow/1PstQUFVxy73jz
	 ITTwVVzfBgBvElHxG0NptghvB4Mv2Ay1yuPKR2oNGixeP+DrOhJPjAGCKFLjkAurmJzbv
	 xi6idl5HPgXkYc7O9d7NyWAhmN6UIAtt7KNKvWaOfrY/tKQRY4ifi1l+PxJOtR13N/PAe
	 Yuq8MFTqOw/M5q//afK+RKpdA+gpXUQ5HqrwPdPjeAXybywSmirHq85PraxqpwGEkG5xi
	 sX33uKw9WiuVipnPsOE/V/osm1/DmMZ0rMYqNgp7ZHLN0xJdm1oXu2ygUeVq/v3nr9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=Z6O8nBFb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
Received: from sender-op-o13.zoho.eu (sender-op-o13.zoho.eu [136.143.169.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4984606A31A;
	Fri, 25 Dec 2026 17:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4984606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=Z6O8nBFb
ARC-Seal: i=1; a=rsa-sha256; t=1798219560; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=edNypOZFC4N71tXQJp+Q0BDdq9Z/VtPOz9U28jKWoh5DP+qGanWmH05nOSMs1P4pEgZ9cbGphrjeMzjEoNcsaNz7at0vRr/iiWPGuwhseaWNLFjsIilWtP85nqNtFqFno5DeN+5y7JpKBrBDWZHuwPE8THQ2rYwyPOLaoV9Ee1Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798219560; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=EcAL34G6GVfgy1uprqaHegPYcJdo6n2sFhZDDHFmjS8=; 
	b=cblRB7+tr1jtivavCx1WRTT9x8diEn1HG56S3mCGwUHPpqFaKxYOstWMP2MCiznWLWi2UCtUzmvMRik7beeHJzU4oKul+o1X2uiYj6zwB27mCeDboNsBwac/tLTIRF9qZjcTSvvmftxdAk+bLNB7YnGOIv3Zhx+hWoawELTFQFE=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=Z6O8nBFbBu5kCxl8WZfbt9nbCx178iHc6Jck4rYbF+UMX3m1HcZauVtOTNs4iZwpdxeHMtt8B6VmQf53kuSYEt5GnOQ6q8a989QQY1zzkO2jigCBC+LoJQiy2eENWXv2V8Umz4wiaNFppLB4wbbN8WhxLi2pQe2VSKa0YV4Gj0g=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=EcAL34G6GVfgy1uprqaHegPYcJdo6n2sFhZDDHFmjS8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1798219559612876.3631719217318; Fri, 25 Dec 2026 18:25:59 +0100 (CET)
Date: Fri, 25 Dec 2026 18:25:59 +0100
From: Luciano Nery <luciano@lucianonery.dev>
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: "dmitry.torokhov" <dmitry.torokhov@gmail.com>,
	"linusw" <linusw@kernel.org>,
	"linux-input" <linux-input@vger.kernel.org>,
	"linux-kernel" <linux-kernel@vger.kernel.org>,
	"stable" <stable@vger.kernel.org>
Message-ID: <1a2ae3cf2b0.1891401920802.8332946522608924000@lucianonery.dev>
In-Reply-To: <CAPVz0n3u-csFs8weieONaJn6ZQEOY1dRvBuDBCePS41U_DmASw@mail.gmail.com>
References: <20261224102310.1983759-1-luciano@lucianonery.dev> <CAPVz0n3u-csFs8weieONaJn6ZQEOY1dRvBuDBCePS41U_DmASw@mail.gmail.com>
Subject: Re: [PATCH] Input: isa1200 - accept a missing "pwms" property
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

 
> Hilarious, this made my day. 
>
> This seems to be valid, your model did good. Pls apply Linus's comment

alright, i will be sending the v2 shortly, thanks for the review.

i still have some usage left so i will be trying to get the utmost value out of it that i can possibly can.

