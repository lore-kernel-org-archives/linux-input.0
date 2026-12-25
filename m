Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242355;
	b=oZCFdOueOOPYVA0fdgKtgGPJDfTi44WmoTbCGfa4hKwPvup0jo/S5Sy3aM06UHnBQcoN
	 auwen3UXwbllzyiJmODa6b3qrEqZ8IirruNW8U3iacjJxlG3NwLmMbPHJbww0CPd50Uqk
	 GbeGeocOB8l6FduKAKlJRQ3evgvIGHiyu6yeLYhZCRT5jB5+5xPPj/oaWHpfCYoznk+3u
	 7JI16fcgWytfU1bFQDc9N/C+kUXX7IoCznurWPUQjfRPw/G+u1hiKYnwdtcw6tBeton+A
	 KypPeBg6bipJB2gSFLQqW5HNPNmj8aWtRc3wgdKNxaJpxZL8GVcTsQBCIooPTml9jxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242355;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=Qn/tJH4cYc/nFPCPxHEuJiH2D9Rx79a2nDNZaTBtr1Y=;
	b=NnNha/i5rO1bmfkHAKl2K2ZYrVeUfpRtNLVQ943FnTRE5vfw1ZqgLCwskERGb/P2XTQq
	 YPXUlaKp0ZIiXe3EBe8iTT3JsQktGqeh61prnOwypB/UBtKJTORq2vul4wWmEIKH5UyM6
	 /5eYuDmvUINx9KEvATNJixnf5/DMXmhRIVYaJar9TUc058WFUns9/oeRMcBx/uvaY+YCp
	 884M7D/oMOHWdt3WHbqbh8gSpTtGm++hTP/Mnm4xzH6kmJUC1/bShwiH2Ur6cpeXI19a1
	 UOzBXG8VD8S38Fic/0TUDutATkgzm+14QB8Ce+X2mw2Qrsz0T/KbmSeIhdqPM8G65cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=hWaWedGi;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E12B606A320
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 23:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E12B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=hWaWedGi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798242353; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=Qn/tJH4cYc/nFPCPxHEuJiH2D9Rx79a2nDNZaTBtr1Y=;
 b=hWaWedGii3RjZ2QNVsxbaj8gU57GT7vB8w6273O/K3xy+QgaQ0JqFbgJZvV00azMlT+zb
 3EJV/jzpC8e63JMiDtT8bSP0VCGL+2ZjPlcV4lEB9r4hqSreAcBwsskCpotbXj+upJxqJ7/
 ejfewuGftg8T5m/hqzSqHXg7++ELn/r7BycbERhDdXazHQOcRTQ6UmMoOWniLsO1mzneW2e
 QRuUIi1RLKxntBuKYyAiag0X1Xd1+wd7Vy+lMXsHT8xVB3dRkETWmFIJ8Y8K+aFWkCYkT4K
 5fi6vmSH8Kax7llNbHj9oC5OZJJP+akByEXqf0sHxhdnVRukWGo/TxLhmFoQ==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xhEyq-AIkwcC8iMPd-oFJA;
	Fri, 25 Dec 2026 23:45:49 +0000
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
Date: Fri, 25 Dec 2026 20:45:46 -0300
Message-Id: <DNU7PLN13G21.3HNNDVCN9TEGN@schn.dev>
Subject: Re: [PATCH] MAINTAINERS: Add myself as reviewer of the hid-hp
 driver
From: "Sofia Schneider" <sofia@schn.dev>
To: "Brian Mak" <brian@bmak.me>, "Jiri Kosina" <jikos@kernel.org>, "Benjamin
 Tissoires" <bentiss@kernel.org>
Cc: <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261225225748.264704-1-brian@bmak.me>
In-Reply-To: <20261225225748.264704-1-brian@bmak.me>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sLDzAfLNYS
X-smtpcorp-track: 3HWQscrb3oX-.LNrzqn_ejbxV.03vlGwST0LK

Acked-by: Sofia Schneider <sofia@schn.dev>
