Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.90.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735910;
	b=s+sQQY/Ler+zvouBUEaW7qg/BdAdAsSWX+gZo6wK+esgiODSQezCKf3q5VSOltr6dY3C
	 vLaxTySn8qkTmwSdal0+ZdRPisYCkRJ4J+oKKREMoGvI9sB1HajBubtdr0Cy/wNQKdZuL
	 kiTVn+snF6d8l19XbdSi2yoOPpeQDtrjYIWgWfJHymJ7VHsTOszKkm7oGqXfccxkaFDCb
	 wqy30arpLrVgZTBcZM2yRisoJcjTil1qZp0YJC7xwPJXq334v28VnNP9h8PyTl3c4HLGt
	 Tgs58sYO1Hje2OzrTMiOoIVPNIYHLtldUPQBJ7sTi/gL7Rs3CptacfcFhYFJi6RPMiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735910;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-JNJ:X-Apple-Category-Label;
	bh=r86mR48yttoDOWAv/dg/cP2/LevgYkvMg+ritvNCOUQ=;
	b=OvoRaZumso5N8CWgjKBQtkgcXe9kidaMI1R2RaBUJBG+ZVcaUA+lSUVfGzx1Lmv9q/9p
	 IqdjkVmmTAXUriduMO/oRI/an7m2gYgOotLOYRFiL6UNmVHZVmRUS1TwdFI4nD39taK0A
	 f16kAvo9Wlc8udkpLGa+ML/ElPasZrHwoi48/+5rtYnGQqmyvGWXBaHV/OEY5pUGDL7O8
	 f9EgZxokIRCQBNlyjeHe+l06VAv27ZMyNnLBoGxZTV1ZBFzy+Y8b+KLN3/aRH1lFXiUfC
	 6l6kaiT/wAOazqHjWBWN3t+4fRgXdaVZcFtg0GpZhpUXPesRUpo/GJgRx96uc4WHz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b="qR/bd5qm";
	arc=none smtp.remote-ip=57.103.90.192
Received: from outbound.ci.icloud.com (ci-2006g-snip4-1.eps.apple.com [57.103.90.192])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945FE606A31F
	for <linux-input@vger.kernel.org>; Thu, 31 Dec 2026 16:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=qR/bd5qm
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-1 (Postfix) with ESMTPS id 18B4A18001D1;
	Thu, 31 Dec 2026 16:51:45 +0000 (UTC)
X-ICL-RepId: 01a2cd03-c4f1-7262-94f0-055ca7606dcf
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798735908; x=1830271908; bh=r86mR48yttoDOWAv/dg/cP2/LevgYkvMg+ritvNCOUQ=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=qR/bd5qmcI+aaFQT9Ret1EuhpkZrXrmTwDAOTVQYZcWbdv4QNwYq2dCA9pIiMAkxi+VJ/KqHdyjkMVhw2Skt8Y5f5xG38racVSHOnxSNVOeAYyV3Ap6ZSveCKeZfvcj6FjaYxoy7UdQ6BW1ORI8CFIjDy0ktlgJw2R97C5wKMRmmuZ5i44kbtXF0jU6VviBun1hFzZYf74ojBogvp85oMLddZV7WOyiGq0RUm5y3zQsQ2xQtGHQ6IqzF0bH+e2QsqqMTls7n77v7VZBeroDpKodRyVwUikmnXMpbte/GTr9i3eM5U4Wh/GY0zqIt1Y7MloYgnsrWTlLmEwYboWQWhg==
Received: from komputa (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-1 (Postfix) with ESMTPSA id A9CAC18001B3;
	Thu, 31 Dec 2026 16:51:44 +0000 (UTC)
From: Cristian Mazzotta <cmmazzo@icloud.com>
To: i@rong.moe
Cc: aczubak@google.com,
	aer@tuxedocomputers.com,
	bentiss@kernel.org,
	ciro.pedrini@gmail.com,
	cmmazzo@icloud.com,
	dmitry.torokhov@gmail.com,
	jikos@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rydberg@bitmath.org
Subject: Re: On the hid-lamparray design
Date: Thu, 31 Dec 2026 10:51:43 -0600
Message-ID: <20261231165143.13088-1-cmmazzo@icloud.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <65fa0d22f64e9e4bdc3de488403fa805b092a28a.camel@rong.moe>
References: <65fa0d22f64e9e4bdc3de488403fa805b092a28a.camel@rong.moe>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2NyBTYWx0ZWRfX1haroVWhg/dE
 JVYCf916opf+24f9h3s4h+9vpLs8CCntTt/TEXCxSQRqs+AsRoy2ghunanqbuPoYEuWsRv275GB
 +8p0jTmFDJMoll7GIUADKbCdcgPk1sJqxq7q8G1eGe/sB8ceorWJTppCF69CSKJGfMLx3CvAb4g
 hXoS54jfy4OT69V7wtMIinK9WsLJUE6zC8c5u121rspXRuB5PYvc3lDHqSROER4HV6I4qjjWotn
 zO8NEtH9kXiCGpQhg20l9D+jZyI3o85dEyzSd4Cxn0UjPTR0oC5rAlhWNGU2D+FynIPnpJx5aWB
 XfM9JboUt+jNQDeDvGgxet6T1BLptjOgWmIA1z1K4Vsd2TF+LGRaWeLNKU5/L4=
X-Proofpoint-ORIG-GUID: ovYgZaMTjW-MomhMzKNL5UxXeAb0E6U_
X-Proofpoint-GUID: ovYgZaMTjW-MomhMzKNL5UxXeAb0E6U_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2NyBTYWx0ZWRfX+UTCQhXYjaN0
 gTtesMw/bcB4ELXvci/BYm3s7E18xLQK1vhRX3WCu8KZFJSk2+wAlWOK1I+qvD5AZvOhYTxQnse
 /FwbCUFIGY6h1ECeFCAWZzzsEs9rXRA=
X-Authority-Info-Out: v=2.4 cv=B8osQ+tM c=1 sm=1 tr=0 ts=6b368822
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=zMoZyIPnO1cA:10 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22
 a=eMOhbpYSLeWYnl47yvuz:22 a=NEAV23lmAAAA:8 a=7h0wKmvJr670wRFAWysA:9
X-JNJ: AAAAAAABrk7Qz7yAhV4dI7rl46Pp5z596FK5TD0ZyCYUau0U30ONjEYqsARwPFIeEtEji8
 XzsMNAxSMAP3OBxSigWT1UupYLwxOGA4EQfp89Y6cuQUKVdpmzvEvhtGAdJLkAiVmK1B41
 NEEPWVJGQf6EICfTJs599IZ23iZTtk2MAUHk0Y7axiPSSaM8iP/f5c0RZNETMXsHyw+8sj
 yGqQaPlhGCCyB7Ul4BfDrnNTL5O5yyCzUX3cQOb59yiV/FatVxw+jGKxqUy6V34kSoS0LK
 jc9NyKtK7X7EUsmkmQJUf3DWamhHlVRI06S8GuNTNyZX/1mra1mydtwMImPNHrSJHlbpHd
 9Joyo/HYDGlcenc502JOJnPQvapbJOBB8jN85IYGS3CCe9MZ7uwXwi4Kup17tse6L+zGXK
 Mdu6kTYe26X4hMSUz13JlcCqKEDm6bOpPRCvPWXXXD7OBo5EW9BP/GiUhx6/hxrntgk54d
 XuyLlhXPdu0WT8ZatoajFVn49dDucsPWjNDP5EeFuQBOVO4hnkcjXE7+H9WbXgd7CDFWPU
 LRWBxZuAdqQ6sxuYmNKOkCNSKzuIy3M/9aOy13s4nzK7M0/7DPUhHBuvO9l+vGQySrb/ci
 vwayqaMIZ94Pyqgw5Knj2XGWxaO6179jIB8eqLb1SM6YNYK+kAHKHl0oN+MYbTmmk5NYIY
 QbhbV4Df9noqqZrgFqe+dAzZr7g/xIvUaaMCFYz9UonuvQydmzV/L7UCKAnO9vku0KJcwp
 3SNKDXavEl6+iLddqZ+JYsTi0VO8u5dl1OductT0JXBas+ICfE8R35LwS+HqQVwqvXwkwB
 hEBrE3DYLRklP+r1SccxCP9r8PNtKO4zfHKC12R6cr/US848Urt64gpw6CLXRLXEsHRHdR
 nvKTKvdfidyecTpr2JFz6rp8RedsqHhrU0u59Ma3EWbV5VmNf7QCE5I4tAe3CZeZZ/ylGV
 OAy4K1wq+WDEmkORLkMBXtTOG2vYtfBXrcsurE+XrB9vLrnOeCsunWroXrYd77zEv8/+k/
 HsbAo6k8GTswjFJsSaioV3AzKub0B/hF2A8fnIHp66EgcB+A6w6cgOgcE546zZEg79a/IZ
 lrcUsXur4h2ejv849vDt9heFFyKxTxUERrAf5xHckE+F+0VBzlKs1UvvQ7TWcEgxmlSxdX
 AAn2A9dX7zEHzOFf2+GBnrSdCa4pc32bV7VK99+blfmxeUcd8z4yrz+7Zv0KhVmCYJh1yg
 K/o67mVHUAS+/a8CZ0el43YLXYvL1l2oeC8/vBeiUt8RtSg4eGPwY2LhyDdjYyfCAIXFv1
 Toy3p4zcR0FS4ArLk=
X-Apple-Category-Label: MTAwOTY2NDY3NDc6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Hello Rong,

I've pushed new commits that should cover all the remaining comments
you had on my code.

Link here:
https://github.com/BoiledEggs18/linux/commits/lamparray-review/

The driver now uses hid_get_feature_report(), and quirks are per
lamparray_device with the optional collection index. I tested both on
my laptop, including quirk strings and temporary quirk table entries.

I also noticed the quirk messages only print the first part of the
string because strsep() cuts it up. I can fix that too if you'd like.

I'll start on the autonomous mode bug next.

Thanks,
Cristian Mazzotta
