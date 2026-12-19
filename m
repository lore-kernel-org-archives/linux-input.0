Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696826;
	b=ftnnd72wDJYELGKgz/I4C+pzsbuFvdGiNmFttMSwMd7/OFVgByx8RvcBmRzP+tOvY/Sw
	 um8HTor87ofN0a/LQ35uSi5UoxTxv4e31HrWe6FH0eleUNTgrL+mvq3kNNGdq4Yytxq2n
	 1WEkDrEDO+8/DsN10Bt6aAVo5KjCJ3LpQFgXVTXgEXmfH3MGCcPJ/ALhGKRosYWrXx+27
	 B0Y7kULYxQud2ktCgDDZmWa24lkSaJWWFz8dR/wlF6xQAoXGEASnNAUjkYvVcGAfzVr1Q
	 xqg6VQLpUnAGOedmd2R+vthWX88zllLYR2x2ily/8/0UzRgduerUM8/w4XLJJiZQ2Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696826;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ:X-Apple-Category-Label;
	bh=9fyA9EN35F9aDhlXBiUCH2B3W6SbbUCO/1gSsJGFwWw=;
	b=kmuTuZQhbLGd2swPFwOs37C6FxuwmCixcqh9VGWJjifVw+tYKtIjJkLkmUTFPMO3C8zT
	 vbeoZ0MqG+C0cZzbj8PMfTkk1W8jmFVPHDivKgYrPbJGyZs8EmQrZF966NfP1Z5VHFkMZ
	 rNSewP9ePHt/IbeWfXCvaRMIe9h7hVAPLg+4/+nKl1ZSF0ysD5RWQWyAOTtCDvhGtt2OI
	 f+AvlY+4q1xwFgZEBd0kmpSPvc3PvG1nzmBLg5YbeB8pE9PwKieDjyKqX2lmDhTZu4+bK
	 e0UrGU3w8yqKwrz4TLvaSXC88uN7NCQBnPhSQ9xpIanpmCjtdKiDaSQZbE0OXpKAkww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=RRWIOhY9;
	arc=none smtp.remote-ip=57.103.78.138
Received: from outbound.st.icloud.com (st-2004c-snip4-7.eps.apple.com [57.103.78.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDF6606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 16:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDF6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=RRWIOhY9
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-2 (Postfix) with ESMTPS id C9E1418003AA;
	Sat, 19 Dec 2026 16:13:43 +0000 (UTC)
X-ICL-RepId: 01a28f14-a1e2-7c00-8acb-992248b67ccb
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797696825; x=1829232825; bh=9fyA9EN35F9aDhlXBiUCH2B3W6SbbUCO/1gSsJGFwWw=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=RRWIOhY9LK9nMO3Ltu2e7TfA07B6k5+MwHHr4dQ9lgh80h1cSJk82vnqNRO8i6OJKKvCApafkiNs5IWfwJ1K4akECDnPKs/cQa/L5cU+RFOufoe4rqoAMONQ8kcBjD7Mx1OkmxWDFPy7Ka9PmwTsdEd3NFrwGwjUUNs6yeIEUTQM3HROHlt5raEPT1Iq5Fx1EYizJgWwfR+EVxkrESp6Px1RKRblgo4JgtXp/sgvcbE0LYHgFcqpeOCO3KMbVMJkDTFcnrLChjbz16BWc/nMrXU2z0lQ8UphfahKGmOk7g0RH3jK7fLuU/VkjpUAnvTyQM8colb8cRvs/8aaQ9QdkQ==
Received: from komputa (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-2 (Postfix) with ESMTPSA id 8F7101800386;
	Sat, 19 Dec 2026 16:13:42 +0000 (UTC)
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
Date: Sat, 19 Dec 2026 10:13:40 -0600
Message-ID: <20261219161340.48908-1-cmmazzo@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <202b4e6fc00c89180490f1125e68fb838649f9f4.camel@rong.moe>
References: <202b4e6fc00c89180490f1125e68fb838649f9f4.camel@rong.moe>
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
X-Authority-Info-Out: v=2.4 cv=MYf5KJ/f c=1 sm=1 tr=0 ts=6b26ad38
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=zMoZyIPnO1cA:10 a=VkNPw1HP01LnGYTKEx00:22 a=HxOO8S7qDNDRVQTpMkN7:22
 a=1-P0SRgB0hgiDeu8hSP7:22 a=pgf_a9laux5OVpNEsmcA:9
X-Proofpoint-ORIG-GUID: KcNdI8oAhAz1wrSTQzDN-rTduhp0LYKl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA2NCBTYWx0ZWRfX12YKIyYy5FlG
 +inhtKtB8NjBFKTC5DcWyLoUPwAW+vHDtgRy/486xglm7T2662rNSZjJ5An32Sova2MN2Nulk4s
 C77tsciix4sHCcnNktXslT+j7Z+LUS8+31AodpBw+p38PT6yUt9pPdBRknQTk+aMyjbmWiFH6fH
 PmFLzE0xUlaxlh4cDChErHNoXb/OKdgjBEqE2dSGipKO5GBCYAQJE/abg1CzLsJ4iyvXtgES8yO
 z6KYZH6cxnwt+qgSMm4xaE1tDuzoBFdtSy3cTPGUSVCqJToeDd4KZgGU1KobTm4tA1Ay5pMXvg0
 byCujAOU5t15Hzk1rjirjrw69ADV5kS2a8ifFGybQiBnXNHokbFqjZuGOddojo=
X-Proofpoint-GUID: KcNdI8oAhAz1wrSTQzDN-rTduhp0LYKl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA2NCBTYWx0ZWRfXwD4RiHVj1wKE
 w7F6nHB4ctYtEaqdDV6s7hOhQ2rSqf9K/eM0dhd1zYfFdAVtT0VXehdhS2hUy+AvfvX9EDrMNS9
 8/r4GcoZ6I0VGfLwKbrF42RkDby1/hA=
X-JNJ: AAAAAAABum26Gtfcrk+1b1XgYbRsZoynkjqft6xUn9eiSeD7mJY7J9nmtKFFQwR9dhgHVm
 YoGX/3y+U4CIg5+YWKSSJdThe1xb/A1z334qgJ6G6Aqj8ySAD+4UH00X4GjN8TO5JVBmGY
 Dz3HR2XyC4AmrBzaFVLHFadu4k710BgxLW8g7+h9Lno2FHlKqdl+UIMbaSjTO+1dyRq5tV
 +T/XYc8c/P0QGF1Jp04RHLq2B31uJrrUK1wDrPj+xtXjSWdzgJn2mo3Ok/YJiZy1qIDq3+
 m3fEdU1virvXWN64XpvBnAbwpXsaIbJ02eT6ItmGyfz7ghq8BtQ+mrbCFQkXSFIF8w+rn7
 bo/DSkKgDHP7DlKq2cfVXjv3jpanuYiy5C+0BzK+MUHifIuE5wL0vQnTqM0HT0dh639OkJ
 +sIgxPyKoX0VXx71arCaOuoUdKc3g+FOg2jL+1lZofCJRLk0f6mCJubQpbLVy0kxAVzH0p
 MNYYKVuwK5Ic5n8m6EhaRYUR9UinnuM+hFa/dzbCVW/KhyrP9sYKiZeCEVRitB/NyZMAx6
 S0kbgRR++XY0xWJ5v+xGcUUnSE56Qpjv3sZlXr1pyOBP0HtafpXC2xEbRxkXQJtE5Qs5cF
 usyNAClShTlBo/qJi1Z3jkkqJiVln3NVkkCdIV3yvA3XM3y4AsiMuT0Cbi2vrnPQiLte3s
 yplenYpJ/XkuUB7niJEVbPxbFqfBGEYHQVCjcwBFJ2cg9ZDWA9yR9/+T8efgpW2hi655dQ
 WVh0saqBr1/ay/RdkblXKCLDjfu1OjIxMFIqCBFuGlcUCePoMNDC52NG0tWia7w0xzOCj1
 gxoAO3cngRqLijM33JlP5D8arJJdxJXI41u2MT+L3L1zbBQBMAyQp9/A1z5V5HFuLatoMl
 PjywIKCm64V/JMKR5NVj3NLG0fK3NLme8VUPPGKQTa0+e+WBtBdyHaiJ83g/nEnmajtNjg
 x1At+w0wQl1B2kpaPPvyrqvHcr2qzQ3lxw63oM4V3SWi6ZgtBRDcxuN10y1DM0GiN+GEba
 dx0ftpqCLzDHQ9SCBKoURzvxIDIJb8RXvfL71ygiQZWEPztsRBxZbw+HUhTSCPCKpf+BmX
 rcoW3nuRlkELAyRAMDsDf/JwD8muWjpymTTD848tWgjg9X1yhCe5JSo/KorOamS+rThTKQ
 YcUKr6M68cwIYA/hieP1FSuq20nqrchp1q/bezpar8//VSJ3j0uEaUp8NbEqXB1lmmcy/d
 sI+w4KVf012u8Jb6iR4GcdmFIpEhH50cZB73yEZbARRj0fIL4CKRr5nVKwuN1/9H
X-Apple-Category-Label: MTAwOTY2NDY3NDc6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Hi Rong,

On Fri, 18 Dec 2026 03:24:22 +0800, Rong Zhang wrote:
> Yeah, it would be a strong reason of introducing the helper.

I just posted it on that thread.

> Exactly. But please name the container hid_lamparray while the per-
> collection devices become lamparray_device.

Will do.

> I am not sure what did you mean by saying "keyed". Are you intended to
> use a linked list or an xarray?
>
> FWIW I believe using a linked list is enough.

A linked list. By "keyed" I just meant each lamparray_device stores its
application's collection index so feature mapping can walk the list to
find which device a report belongs to. In a perfect world, a device
should only have a handful of arrays, so a list should be plenty.

Thanks,
Cristian Mazzotta
