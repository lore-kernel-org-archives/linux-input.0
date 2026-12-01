Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138256;
	b=gBnH62vNS/OVXbO2oBVjEkkEBj/PupaaczeM0hsGaV5pMffqmaj73NokAyni7d3eDVRP
	 m/gIBccejNTYs20U8f+iyDN79lLG4iCfQs7dF4Z6qFJvCh5oZZCltksl9rK3cLJXIZT0/
	 YwaW5dH0KGzD8UdG+FpyYMPYb79rrjLEcKIUm7OpWNc/65MruVMQwG/8m2JCSqe0cWX49
	 DHSNpumFT6I74kACLfMj2SbmB2QyZV+Eo7Bpwtz7HG/se00yRBbjvutJemL8AOuOCnqn+
	 3gUfws9oktKkaoEsAYhF1oIxZu5WIGMp/QiSniJPmxqaOsM00l3FobvgRe+i/uDu/DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138256;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Gm-Message-State:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=jIwpvxH2QguD6qZwIepNMrUbIBb3ki9fpuZNGL7AL+I=;
	b=mvHdyKaudhVS6+SbJaKeLoJzOawtEGPLr7uRSomRf3UG8QX2PP3RJBkDAbHGfnQg+dl3
	 dICnYXYfWivoSqxLI38n9YbvID9ybBO2WWGRyKIJqHzk5lo7lqCGEr1WwBGFDXOG+haM9
	 OWI0w1hcwRBBWwhVkmnCrkhl6ooPxc0331lmFOfBd+xxVfjfOAKQAzGlYD0lRFCafTPHO
	 wcMykFjxLS4JM1vrJ9ZYuIYAstNCalPewqw4bYt8zDQs4wl1LjIM9eKNEWAZAhuUrofPv
	 Yeto7Zfgk7qvDXqVXINsziyPY1/e2pftzFl3p40SukF9j0lSpocVcuXILfWZa/a4vBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=gm9ASPu5;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4031B606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 15:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4031B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=gm9ASPu5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1796138253; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=jIwpvxH2QguD6qZwIepNMrUbIBb3ki9fpuZNGL7AL+I=;
 b=gm9ASPu5Z2nr5Ky/vfkBYk/1PwW18KKAAR+p4irZF/MpXEY2e58pheMJK6kVX0v2cUCEN
 +ojsMu+cecre9vS2FtmDYoF2StFkQ0PdO3dF+dUdYHTo8e1thYTp/oFas9xqzh6zRdWoqUE
 nGo5K74B2oTvBDLpXa4/vmx2hHToOCLCRkTbXlCD6+vqLoGQ34xKsxYG703b/dNqyfbaHoQ
 ttlRZyLuzuBNjTPiIqgCIGEB57UsonHuoR2/Ong81ahHkkX2AfTtlFwQWbZ3kqSYtZZCeMv
 7oIRgg0NXcGcNnU9v5mt6ggmwRLCbSWEZB8P7DMapH+wMETT5OoZT3i3ttNA==
Received: from [10.47.251.38] (helo=mail-pj1-f45.google.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.1)
	(envelope-from <sofia@schn.dev>)
	id 1xYPbn-FnQW0hPw7Ib-v6Kt
	for linux-input@vger.kernel.org;
	Tue, 01 Dec 2026 15:17:31 +0000
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so3056817a91.1
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 07:17:31 -0800 (PST)
X-Gm-Message-State: APuU4Z8wyjjOL9450rw05mdy0GYKqxjk9NOJY+zNbt4h5fNHbH/95fPu
	kI66rseewkQJCy5WKg7G0Rn2BRbS7kjcPuyONJXhGNSlRCOdH8luR95XSQIZJRwuqQXxM5p6GWc
	FXF47px008dAaLjX032iL6OkmHfzoUwA=
X-Received: by 2002:a17:90b:1d03:b0:3ab:7031:d962 with SMTP id
 98e67ed59e1d1-3b41caecd21mr36366012a91.41.1796138250374; Tue, 01 Dec 2026
 07:17:30 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260813155312.106584-1-me@idank.dev> <20260816104308.31972-1-me@idank.dev>
In-Reply-To: <20260816104308.31972-1-me@idank.dev>
From: Sofia Schneider <sofia@schn.dev>
Date: Tue, 1 Dec 2026 12:17:18 -0300
X-Gmail-Original-Message-ID: <CAMoDTWiXsrEs3QJs94idzxJfBp+q3qnK1QoWY0vJQJO5AGUafQ@mail.gmail.com>
X-Gm-Features: Aa3M54pN54d8qP2GQoEeA9dcO07UKHolieVYpbUZ_inAwC1n2dyWxkxHvO8CL-E
Message-ID: <CAMoDTWiXsrEs3QJs94idzxJfBp+q3qnK1QoWY0vJQJO5AGUafQ@mail.gmail.com>
Subject: Re: [PATCH v2] HID: hp: Add support for HyperX Cloud II Wireless
To: Idan Koblik <me@idank.dev>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bentiss@kernel.org, jikos@kernel.org, jkosina@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sFFK2-wPTv
X-smtpcorp-track: d6pj2JcENU7-.aPzNKnFxTQFM.Ap4bigm0ELS

On Sun, Aug 16, 2026 at 7:43=E2=80=AFAM Idan Koblik <me@idank.dev> wrote:
>
> Add the device ID for HyperX cloud 2 wireless, which requires
> the same handling as the devices support by this driver.
>
> Tested with HyperX cloud 2 wireless.

Hi Idan,

Now that the base hid-hp driver (v6) has been applied to
hid.git#for-7.5/hp, could you please rebase this patch on top of that
branch (or hid/for-next once merged) and send a v3? The context in
drivers/hid/hid-hp.c and drivers/hid/hid-ids.h changed between v4 and
v6, so v2 won't apply cleanly as-is.

You can keep my Reviewed-by tag in v3.

Thanks,
Sofia
