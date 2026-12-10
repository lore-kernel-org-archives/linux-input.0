Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891896;
	b=VtXMwhV8y07IDJl7rh9EAb4zxhWUMfz5BYF6Te/kasSsFOofNjyBdby/en4njvdwALXh
	 8WLslXxs6OrbB8vZ4bb1d+ddw4ULNwcV3owAPjri83lp58mE4Tmk96V/h4MFXO6JLcV57
	 KjaN6uxzOBnzCRG8l7Sg+mN3a+nLTHKbFPZUNZGIPY3YmRSiEhhGGgVqa8ddPUTFPB5m6
	 i7UFUamIIzqIj8aQzH1LhiO30YouKTT34z2fwvNKWbYoUYh9efmujdlCPHNFYB0/Mm+rC
	 p4tyMoFTSuzIg0qcg7/Pood4okbwwkw19/uUxVeOy113lluhDceZ900ZLPE7CqqvHnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891896;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=Z0AA/M6KAvk8hTJ6WiuwaYOk0rKZ4W30XlGav1sR9qIYWBtYsepcaRp/YST3FQR1OGmS
	 4GeITcKGszwp4MD9R6vtKm7yv17N9GVrTYp99lWzXj/9ZFith8sAw+/chu2nHsMdPhPzh
	 /+xwAVwDrYFrzKBxPPLiGJaS3GQfqPmCL2GwZAkiRiG7vMmb/oejturgjLIkVl2pkEPWd
	 hqVSFxYmudn90DzKWDehiuhND/k697GR3rMu0SfGwT6GMuQROfLWBQ2kYCnaDrYBPA0XX
	 rF1ReqfvgHUI/KZQ8oZpkmmuINdHVz/TidgeAkxPC7RVUHUUzp6dmfjgXF+1IKxV1ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=MSbdQooo;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b="LxPIpvO/";
	arc=none smtp.remote-ip=23.251.234.101
Received: from e234-101.smtp-out.ap-northeast-1.amazonses.com (e234-101.smtp-out.ap-northeast-1.amazonses.com [23.251.234.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CDA606A325
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 08:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7CDA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=MSbdQooo;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=LxPIpvO/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796891894;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=MSbdQoooXbHciX5qVJR7q2JNfsVyhaoORyjE3+TEgV69hvH2Z3Ue4v8L7iBFwLH0
	BOs8cm+IOAEDmPM2n8qjUvCuH509jDL34IZkGxh1IfoeTivuM6SepMJwU6djVLoMaWL
	/3ywp9fY8Yb7eh5hGIoLJtwH2/TaIZXnG4OwyJwo+jZR1h/VoUREU2ZJkfwQEFBCo65
	2KW7WJpr1JaMVVRHs004TgZTqEKFZigTH+8fFxoVkDPDRzpqIHKSfC5UtNgEIXL1RWA
	bA2JOgpIa51ys+SAyKIiSHqucMKTzjLTjmzWowrxCfqe6MK+88ow0R1Ht2N20l9iGLr
	1TuMVbtQ7A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796891894;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=7YH9Nd6vXymcvKsFy89C0aJsLWoQmM0W/2eRIe1Vdnk=;
	b=LxPIpvO/thH9qTTThAYdXJGzUOuvqayNyOW2iSAQmlXBhJVBYd6USHBrv6I/dWi4
	fpyFt8IIsb3j7rRJVNTT2X9bfQJ6cjy0I1NiNiPb0YesibJFfjuh//ePNDKNVvrk0NH
	6qa0IkdBiAskGCC/OMj0QXzftsAxAN70loh7gQ5I=
From: Customer Care <care@chinamailservice.com>
To: linux-input@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8B?=
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f1a62d3-2dd2cd8a-2ad2-4ac6-9598-79247eaa5d5d-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:38:14 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.101

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8B
