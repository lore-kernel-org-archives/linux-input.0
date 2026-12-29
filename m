Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.224.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558538;
	b=Hvo6B/2GnnSRHg/3Brm3hQObSGOr29y21ypvLfmEmfQ7uRgdSb0k3bnvSQSxlImEy9r1
	 UGw/ecBOnEfl/2oETRo3N6D0INky3FCn/Vf6aVWDv1DvpHV3Iz1c0ZTLxqacFVChp6Ivc
	 nCqRc2O51SX4Hk4i+3eUNGippMtwlM7BXee+82vnfeSQ2erVyMDaBm9si+nM34m2edqsF
	 WGPC2PXbLPPN7OMOyszAJbtWpAWFDU+wd5yzJa5tgZ0vXVZuCdlf5Zo37MF4tPtn2QSYS
	 2p7cUyur3XWHUU8qun4gdHIcGY7r5H4zMOeDMcqSLtJUc2SnNdy2zO5B5DKKNcLtvtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558538;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BlackCat-Spam-Score:X-Spam-Status;
	bh=FEpkCOfiZbkJafptFb0yOvVAZ2LzDb2ODsEbn+gMKaM=;
	b=Lu7YeC2Y25spAmbjfsIJj8IwqYN4gvK5MVhBHXS55kjqYpVK6aTohyp9L66pLLPE5u0E
	 V/S1fAt5Il7dYrLeniL94caZfcB0qp5rqa8zcsWqnJGc20Y+K7sTPnRpqe23EP+1NgrHa
	 qzdSMC9SKwuPlNubnrPhJEoXzinYiNbXVPnc/AcGalLp58HF45oGXabIOlyD/AzvdGJT2
	 eICqPYZb2avHAdFSJXmniBNjf7RT2YEhacWpCWc4LMlMriptXXfsJ0l0ZpQfjZMXDZvi1
	 I9pBm9aSKYU+NRzeKMQyEUcMEKoocjaHUIyarw9KQQ98O0A/JDObhp9Ex7sqTnwIZ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tom-fitzhenry.me.uk;
	spf=pass smtp.mailfrom=tom-fitzhenry.me.uk;
	dkim=pass header.d=tom-fitzhenry.me.uk header.i=@tom-fitzhenry.me.uk header.a=rsa-sha256 header.s=mythic-beasts-k1 header.b=DXVyvwcq;
	arc=none smtp.remote-ip=46.235.224.141
Received: from mx1.mythic-beasts.com (mx1.mythic-beasts.com [46.235.224.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98626606A31F;
	Tue, 29 Dec 2026 15:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98626606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tom-fitzhenry.me.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tom-fitzhenry.me.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tom-fitzhenry.me.uk header.i=@tom-fitzhenry.me.uk header.a=rsa-sha256 header.s=mythic-beasts-k1 header.b=DXVyvwcq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=tom-fitzhenry.me.uk; s=mythic-beasts-k1; h=Date:To:From:Subject;
	bh=FEpkCOfiZbkJafptFb0yOvVAZ2LzDb2ODsEbn+gMKaM=; b=DXVyvwcq2hSBoMb/DdO+OjQ5BK
	WTxbQa1tky8u+iM6XcJU6u+PQJ9fdOuKZfikMgNJ4j4xBsnQWb0da/Bq69alLW52IcTPA/vH4CrqR
	TxM/SLVayJxS3P8WuKDXBrd7uGBFLpRHfd6rSsoSfVyxq4dNM7e0fyzQNJ3fG5ejutYjBkWdQ5oZq
	TH9Dgc9ykbDvDYy4a1D3wqJwquDHg0nMt3IPOpPX08xNPxwgmGjFen3vDUK/MU0j8dhGpaFiXN8eu
	tYwIrkzuoYilSsZdn4oe8YW/ueidCBHVc8xWXNRcPLmZEQRGN4fWCE8Br0kD2FTwC97iOazreXTHZ
	W7xV/OnQ==;
Received: by mailhub-cam-d.mythic-beasts.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <tom@tom-fitzhenry.me.uk>)
	id 1xiZEW-004iM0-0a;
	Tue, 29 Dec 2026 15:35:29 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/3] Input: ff-memless - fix live updates, state, and
 timers
From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Jiri Kosina <jikos@kernel.org>, 
 Benjamin Tissoires <bentiss@kernel.org>, Ian Rogers <irogers@google.com>, 
 Vicki Pfau <vi@endrift.com>, Denis Benato <denis.benato@linux.dev>, 
 Roderick Colenbrander <thunderbird2k@gmail.com>, 
 Sanjay Govind <sanjay.govind9@gmail.com>, 
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>, 
 David Heidelberg <david@ixit.cz>, Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, 
 Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261224051820.3549373-1-dmitry.torokhov@gmail.com>
References: <20261224051820.3549373-1-dmitry.torokhov@gmail.com>
Date: Wed, 30 Dec 2026 02:34:45 +1100
Message-Id: <179855848522.829327.1085963972507074023.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openssh-sha256; t=1798558488; l=668;
 i=tom@tom-fitzhenry.me.uk; h=from:subject:message-id;
 bh=nzvw8SbfNHU6EsRxb6+Lx3UMFaNgFIBfwI+GLBMyH/Y=;
 b=U1NIU0lHAAAAAQAAAEoAAAAac2stc3NoLWVkMjU1MTlAb3BlbnNzaC5jb20AAAAgDXehCuTKA
 LHgb0dV4iN0i0u2llSZLYgKMx+YPQY94aMAAAAEc3NoOgAAAAZwYXRhdHQAAAAAAAAABnNoYTUx
 MgAAAGcAAAAac2stc3NoLWVkMjU1MTlAb3BlbnNzaC5jb20AAABA4XRDMK0blYYvqCtb6qvOGV9
 KihGk0DW93poTOMgAWZZLT5FcrB2NYTTCmMfpxmCovyccxlAd3YB6C+gvfAWWBgEAAPWM
X-Developer-Key: i=tom@tom-fitzhenry.me.uk; a=openssh;
 fpr=SHA256:iW7ZhkItpYkdkVqq2vhEns5lEAcinyFe0f7Wyyt9NdA
X-BlackCat-Spam-Score: 19

I tested this series on 7.3.9 with KASAN, UBSAN, and lockdep enabled.

Without the series, live-updating a playing FF_RUMBLE effect with a
1.5s replay.delay kept rumbling through the delay on an Xbox Rematch
Core (10f5:7127, xpad) and a DualShock 4 clone (054c:09cc,
hid-playstation) passed through to a KVM guest. In QEMU with
dummy_hcd/raw-gadget (xpad), I also reproduced the missing zero-force
on delayed live updates and the duplicate write for replay.length = 0.

With the series applied, all of those behaved as expected with no
warnings in dmesg.

Tested-by: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>

-- 
Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
