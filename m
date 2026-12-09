Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809603;
	b=RK3Fg4JxTqV8gLhDWg8jlHihQvx1/eTztIJLh3CYWRanx/3KIluJltBQ4vIhRyEoHOc2
	 Yoz50S1dTjokaVK9u56iYkRp2sPHpFJ7ZQDzm/hvQMdRP1HScBB8B5X3NZxHjvOwuCnJL
	 l7PCIWrv0dLrAK6A5fTrZjbiGqZhaLjG0ErCGz4cXS1XPrN80GaLSY8vwQDyW60pH02oT
	 7K23DB9c3S5BzuTgGwVGuDcK+m3pX+m8ekegpcOmtUAgRzBlAlrCgDLEZGi+N9QDNSpc/
	 h5uTduDLdWqKK/EHIGvD3+n2lVAktmyJIXGxWFC5YSA5hmhcDIcrpJLtDzwhUmoKWuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809603;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=ohMYZWplT2lDIu46B15QCQzXVcYSDNSP9jGWJn223YDCoWAslzoaIipfaKGWkdgANVXS
	 XenXDf8mDhIIYNBGvGnMdBEjlQJJalfO4nWWMyG8ria3X6HqCfd94pTlCgv3+VvihLBkh
	 XvUzRC2l7CNq5j3HHQ1JeEFJn7SRO2woUP7l6XJ0SWENzaWBS7bjOnNJf5c/VyUpVxWNR
	 DTTzieMWPFfZ02WltUr4QgYT0wqRp7i0uwYbhUD7YrFOEWo5Pr4nYGPYqssuV4z4Yswpz
	 dsYAELIn40gy7FKPUMapjc+LlEbE1ADUwSeJGSimlXvQu6lVXceeN0QnImPUx8yk8OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b="hnTUw/e8";
	arc=none smtp.remote-ip=54.240.8.61
Received: from a8-61.smtp-out.amazonses.com (a8-61.smtp-out.amazonses.com [54.240.8.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F75606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 09:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=hnTUw/e8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796809602;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6ySAKuXgBzIt6qj9kBNL2M2tWrx5eaPVgLCTbAnu0TE=;
	b=hnTUw/e8yBY/3zaualsY0UB1Y0IEkBk+JkQvN/bM5QDqmiw19F+fJIXbczFC/fWh
	GIVXqTrguvVORvN4kVVIO/l1LZ3DS3qiyH/vaURSAUJ9QAwHwAwpFPD+bEYGznWx4PM
	UR5mpj5GYST4ESXKywHasVj47flNDnZgzYb/yv3Q=
From: Customer Billing <support@mslogicmx.net>
To: linux-input@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8C?=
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
Message-ID: <010001a25a32b515-5f9bbb89-5424-4351-8c18-7defa164e4d9-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:46:42 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.61

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8D=E2=80=8C
