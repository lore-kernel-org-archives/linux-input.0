Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128910;
	b=VZ9hw7V0OMmy16ihjomjmZB5Sj+G152W7EZRRpliRTK3YTHTqCjx3SxCQRYFyEv9FsUz
	 N/xaGKMFp/IdS4rQ4vle2Qcm+792iCQiy1HZudxtyUTrVilKiPpLl76gjH27cXg1Cua4K
	 h2auWlJSxFNu5Z0+uIus44ZHv3/gNFsHFgyXtcoGg8obuHEFw7mXlNzJIVHN2Pp/6R7AD
	 fJ0qa/tnNe7TfIItW4yr6+N+4afGHsnwezzzUXVM5q67XuHja+WQfxpxV1rK+fB+mKfrt
	 uHUHe3zgNBTsrzsHeEUbETfkmBEs6z/MjgMt8enM0vriAnFeVFYmF3ce/KsiChpJvqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128910;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1FUbtRciU2hSZBFnNEXRottb2UHPGZj0N5Xp0849SSg=;
	b=RBVeWvzHw6U28NKuB7kpXAOoiYKNprqkgvQO/z3yp+NxC6/y+yT6Bm796UMKI8qyB0P8
	 2NrEkMAXFBbr1+2KaOH8N2yPpujAK/Kqdp5m7/ROSLkSnA46ao2JqL9IXziOGJ3OCyhjE
	 ca9fxsi0ISkTKsw/B7Z+re0N9BNTnb3H2ziAHGbfXL3+FJ3l348NClw2oNRmWtnHxOUSe
	 ifX6Ny/yj32t+gN3d+naKW2LxvOaEuuzhKDQ3axTnt7eIWBYacPep12TEaWvnSkXgu1gA
	 D0g4lGZvlkeoab9ri7t6aELs7RfMSpCpMUKyeb+1lJ3CfYCuuB7Ht6xB56wP6vtwDfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=VSwocldl;
	arc=none smtp.remote-ip=115.124.28.219
Received: from out28-219.mail.aliyun.com (out28-219.mail.aliyun.com [115.124.28.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297C2606A31A;
	Tue,  1 Dec 2026 12:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 297C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=VSwocldl
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796128906; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=1FUbtRciU2hSZBFnNEXRottb2UHPGZj0N5Xp0849SSg=;
	b=VSwocldltW7bwxTeyP0wHKZMvI/c9CnKOklNT9HIF7OzQiZVPNI905pb/5BP6opJLHGw73qgvrd3u2ZN9sA451foMVev8eM58gl2ClMy85qMi8AdQfy8bom16SRnCbHxqxINjYGCw6ntlqwGiKcY6+RqqzIB1FVNQP8LAXtJBgo=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1975037|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0249584-0.000238483-0.974803;FP=18292207996290874811|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kEGrT09_1796128906;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kEGrT09_1796128906 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 20:41:46 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	liuc63@xiaopeng.com
Subject: Re: [PATCH v3 0/4] Input: adi - more bounds checks in the gameport packet path
Date: Tue,  1 Dec 2026 20:41:45 +0800
Message-ID: <20261201124145.372124-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201122314.361354-1-zhugl3@xiaopeng.com>
References: <20261103084135.426629-3-zhugl3@xiaopeng.com> <20261201122314.361354-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Dmitry,

Please drop this series.  I had missed your 8-patch series from November
30: patches 1/8 to 4/8 cover the same four changes, and 3/8 goes further by
folding the model tables into a descriptor array, so there is nothing left
here worth reviewing.

Before sending I replayed the four cases in user space with ASan, and the
results match what you describe: adi_read_packet() stores data[256], a
length of 1023 in the two-stream merge writes past struct adi_port, a
10-bit split larger than the 8-bit count gives -1, and a 15-axis packet
for a 9-axis device walks past adi_wmi_abs[].  All of that is already
handled by your series.

The cyapa_gen3 v2 sent in the same batch is unrelated and still needs your
review.

Sorry for the noise.

Guanglei Zhu
