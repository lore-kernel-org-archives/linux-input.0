Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749312;
	b=cNmG4WzVPZeuMgewzrTGrwnpG7kl+HUct1qfneQ8xQIWLMgzNVw4ZModLdlhBP5f77Wb
	 wnWAsBP2IjooLkEVmMKNmwOrkwZwkIuCWg3U7qmILUDYFkKpW4Qn0KMW5IAw4CiWywFzo
	 IFi4KDYBvdg/1RCbfvCMcdGags6DH3W6mrqTxK+OvcSuG6DEbJ/AOqVweemyDfF3KzJL9
	 BkV1e2xiyQ47nC/3xQst6b49ZOwSGUb6A2UvAKhnknH05Syn3tuZr5EP7FiRs8zpx6Kr5
	 MfBJXqoCBpNLtTDhwR27sPUZTylXuFXmKRkS7kZ84RrQzBVGByAKIvVXvIEqlqK68mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gDcg39+t/5jOeNZbcUi1dCIAoO4FHJRMIFfNZijmvdc=;
	b=Tf/bLQxfa8Qxhnf+a/acagJFFJ/B6F1n86u0QfpF6KS4pyUY/V60yf0nwBkBGSpA+gvx
	 mXglTiSyo5TFVILdbJmB7GrTJ86Q4nqh3fbvHLaA2l8FK29baTJfyjnQXgrHh9okLr0br
	 SIVXSzi//6Y++PGCsAvvJKeyKLjKqvLN2zyuPyRfWDf1KX7ZIup4ybVxM8UY2xu2QL9YX
	 E3CSyf0gPrmz7tOAn9+fGGqkGYoY5xkW9mVCu63ndpk6NmnNzE14akz4jfROtAaBLpcEd
	 1vL5e/v05M+n6YLBTpglQKVl+G17bJANickC1w+mTi1MdiOEBPQprN6ynne0HgX46AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ilkd5Yfn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77743606A32D;
	Tue,  8 Dec 2026 17:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ilkd5Yfn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96D2C1F00936;
	Tue,  8 Dec 2026 17:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749312;
	bh=gDcg39+t/5jOeNZbcUi1dCIAoO4FHJRMIFfNZijmvdc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ilkd5Yfn9GSbPNvzZ9tRciBF85rUloioNITH5reC4EOJodcjTvdZl14W47le58eOo
	 eneQ7mVX+H/lfU2p+gLFLXj1Hc1gBlHvIbykwRoGqLrXic7dvIIQwGKekWy9NzPRxQ
	 vCFQ3gXYfui9xiFt72/vgr0vdWBchOZCZ+EXnm/6XqlPHN7eRsHzZ0FCKfYk4LeaT7
	 ll6XKuh54F/6qefKCWNE21HGA8Pa5hs4u9qnRu25e78Nh+vNdeWgGexkO9cc+lHZmQ
	 h3OdDwqQrruOZa3BeSB+xtKDGYpYrKYjqNykaa5f+bl85/IKw7gZf7fsBkxofQDhq+
	 mxGW7XICRs6Uw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: Re: [PATCH 6.1.y] Input: elan_i2c - release firmware on the too-small error path
Date: Tue,  8 Dec 2026 12:01:22 -0500
Message-ID: <2026-12-08-1-daily-reply-0019@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208103526.781787-3-andrey.misyrov@gmail.com>
References: <20261208103526.781787-3-andrey.misyrov@gmail.com>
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

> Go to out_release_fw, like the other error paths after
> request_firmware().

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
