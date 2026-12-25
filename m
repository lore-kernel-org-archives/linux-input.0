Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189678;
	b=mHOQwi6AP/TzXJWANIax5dZYARJ0KOKZOlwO1f4jEXVL/IQcwRMp5cOr06TasMO7KlZX
	 25TNAcHcoX0PEWBfLIiTzh7sCIv2P9z0Dn7koIjtR0kFIEI7eE5bzJ0emA584dJCAMQID
	 XIO35vRmvbxNegciJnAble2Z3eWXTQzff7LPhJD5ycPdVGOXGYtJVNKeZji0XHwtsypWy
	 xl8e2nWoD9A4nSlVPGddhLqD8iQ9gqjv043dx4oAimFh4Sz34l8l7FrUw1fdHy8XDGIn5
	 uLzjxPjNaACAgmE0/Yv8mj0LxQDfXkF2eIzpUKCGa7gKqZoVmk1NijGu4i4Up7m/g6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189678;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=40Zjzxd5QliCTU2LQunEze8E4aOv/BHPyPnJbK2IQoc=;
	b=zmac1POaNqyHzG25iUwNYV8VVJCek8WoWHNmulqFHPlnmI7zkNb1FtpDClH6waCHg4kf
	 6Tkw8mnuhwnQyIn6CS9Antk9BfkTwoncVHdzbYGMY+oW8/LlU+G0IasfVT6nTzjK6Hy3D
	 ikzQVPxz9xdKlV74XR1oEagNUs/v1tXqSlAysjFLYU5OQxUoN53s+G8b5QJ7fyXCHEzUk
	 QZZYeDtyVgNX87iZ19ZLXJ3Ze2+HNRJ/6wYFWg0zcfNFj/uBnwsRpdf7J39LTNcFu30cW
	 PvFQ5GZlRi38hVbD0pBmm32dEF0lWIAZc0/iQzKeBHmG+2c9CD579aFEJPYZ0VtsxUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=PGhA3M6Z;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCB8606A32A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 09:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BCB8606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=PGhA3M6Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798189676; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=40Zjzxd5QliCTU2LQunEze8E4aOv/BHPyPnJbK2IQoc=;
 b=PGhA3M6ZYVvnfZuKFdhGs2gIWzgdR/OsAYwOQc+mNIbrdBmMeqEi3XMEtsSzP9jrPRxMB
 3vGq6kVFFSFd1WWJpmRLngoCEcype3ytVPWrC0zNJ+/wWbX2LB2qWXz+cc3rqZhSHl20/ex
 6jIZbceprBPefPcX8p0OShpCh6XQp8xhbTDsWpJc5r3Lukg+VSIwYNblqCW7qNmCJa8BsDy
 XvixDOeMLnnbgLpIWL4xSX7A/Atc4DEMUQVg1F5WheKDoeTxsIzjQkjmp+rwTa4oYrnNtBi
 8E4N0vR6/p1t5eMUmNl+C59+q2EAEviCwC7qLZN2K+s+fs4ThF3hVInkJ3jw==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xh1HC-4o5NDgrnu39-l1PR;
	Fri, 25 Dec 2026 09:07:50 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 06:07:46 -0300
Message-Id: <DNTP1CLM6OX6.GPEYN7O848X0@schn.dev>
Cc: "Stefan Ghetu" <stefanghetu9@gmail.com>, <stefan.ghetu@nxp.com>,
 <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 4/4] HID: hp: Add support for HyperX Cloud Alpha
 Wireless
From: "Sofia Schneider" <sofia@schn.dev>
To: "Brian Mak" <brian@bmak.me>, "Jiri Kosina" <jikos@kernel.org>, "Benjamin
 Tissoires" <bentiss@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261224033418.3235929-1-brian@bmak.me>
 <20261224033418.3235929-5-brian@bmak.me>
In-Reply-To: <20261224033418.3235929-5-brian@bmak.me>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540siY2KX0d_W
X-smtpcorp-track: ICejbGYgPsix.0PwJmud8KoUP.M3ElCgw_gnt

Verified no regressions on the HyperX Cloud III Wireless. Thanks!

Reviewed-by: Sofia Schneider <sofia@schn.dev>
