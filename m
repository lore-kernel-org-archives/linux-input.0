Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555718;
	b=jKoB+slbsfkOUJjIXiYQFZhxbfCiMyD53RuVQCAMiMg3krKRn5Jn6Oexfi8Xxpe1JpBF
	 YHCdZoDuMZVt5w2/AaipEG0WDDpsgsGsHXqCl/1g9gW41pCVfcTnZZuQQUa8SRP7KGAUy
	 a3fgP22Z2EJfkg0JTxk5G7VZgdgLkisB/msrVprlURSgUkq+rjDSdpf960cgCzHGog0BI
	 iJM6tmB/LDCTbM0IEl8dBY/PeAXvIefZwPZtDRzCco7UgDvgwYVZ80LNCUxPQDY3nOA/y
	 iboluJEOX81SEx4oXRi1n9q9sYtyyUn/HSoqAVzP30GHBtS2XLXDg4ROzZIhvEr29GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555718;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-JNJ:X-Apple-Category-Label;
	bh=i//lxo50hPS+TpaNBTR07mqNaWvN+h0TgJc5M7mkV8k=;
	b=vmDkJUWyuLXClkPEd1D+ce7V+Dc9AMGeC5jRwV2kpKrcwW1qANl4vT8qMddOFXXxVwzD
	 A/vlbNYXWaaAW6NyNM3pzNPmHVcYr0RVs9U58YIoLDSzrieiM2FMsJzWk9AxKUfwh3n0M
	 B/2IfYS2uok3syD3FbhixcPSWEQsViM2XkIicP/S1vGEF1K6hicfmpH//z055xLfTFrrY
	 MfX8Znu+iP9bFMa28wlPpIxB2NEzXrn8ZbH/xCh7evIFd1/jaVFT472Dp01fobIGT8FKX
	 NIQvlkIi2UU0XCw2QlLqsB15o/RTwo7q/jbYeptpweO2kA8+5BLifxOQiCbgYrg7HEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=J2vxRy4S;
	arc=none smtp.remote-ip=57.103.91.83
Received: from outbound.ci.icloud.com (ci-2001i-snip4-11.eps.apple.com [57.103.91.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6C8606A335
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 14:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F6C8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=J2vxRy4S
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-5 (Postfix) with ESMTPS id 336081802038;
	Tue, 29 Dec 2026 14:48:34 +0000 (UTC)
X-ICL-RepId: 01a2c246-4263-7f40-9215-c9c7911f0adb
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1798555716; x=1830091716; bh=i//lxo50hPS+TpaNBTR07mqNaWvN+h0TgJc5M7mkV8k=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=J2vxRy4SxIydJW6x5fPTiGjq5O9N29ea136UrgS6q0e0BZhDrvOdOAhSDW/g1HXExUCr8hA5p0HNaOvHGk1kkWx6CXH5+VIbSnQZtGRQT5rP63Yo8a43XmYMnqUVpCfmXMwt6u3cqg9m1zYRbgrVcjkk/oOmc5/l/eyPsGLmID88aIIeT1to3oSCUpi4G6JgVWyKUDod8IdyJtlSs67XKzNhn8e2MYvt/RdIhWbnTHv2HZ6FhTKnCfm3IpcAUAabUHINFKiuZE+2Z0icWGvQKtwmIgS3f/6UtkZASQnTMl4VTLaaoOn+23aVkOxExURq/swsCorxQdBVXpRFxQlzWQ==
Received: from komputa (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-5 (Postfix) with ESMTPSA id D360E180202A;
	Tue, 29 Dec 2026 14:48:32 +0000 (UTC)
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
Date: Tue, 29 Dec 2026 08:48:31 -0600
Message-ID: <20261229144831.8322-1-cmmazzo@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f07a69ff209b6e1142dc0afad9db73bae3a3660f.camel@rong.moe>
References: <f07a69ff209b6e1142dc0afad9db73bae3a3660f.camel@rong.moe>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1OCBTYWx0ZWRfX1Etav+PeeDAe
 N82RRbhaL7H5ESz7iJijBM43GtVEwLUnxrtn9dKcbDALvX9+fFqfKRSgkKc6925RUeU7LoPl9+G
 OKXzTKDsogU72zglJpX7ANTwLvoBXWCzfxsDirM+/7Yn4MQPZeQCK1+ViKT6WsHjyhxrvm8Zerc
 /xSAvTHzvkPhpNL7+hf62QaqK/ASp+SmmFrV8nbHaL5odd7cmluBh/G3g3RxKvPJmgwHcPUuXeP
 jBMPDEhw9oqF1tKVM2UWoZNVbfVtnBFhugivUboNOshw1moecUYzkc1ySlAW2FSeA9cxeUSRjh8
 5Aw62o9VkZUfIjDhygX27HHdzU/FBf9tlpJSr974G52UkKArIGgU5+ydpqiByk=
X-Proofpoint-ORIG-GUID: E_IAj964tU9y4XQJge-d3fwuJtCPwd8a
X-Proofpoint-GUID: E_IAj964tU9y4XQJge-d3fwuJtCPwd8a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1OCBTYWx0ZWRfX884AmQKmQdBD
 nYYKNpSJMm3AUaJDLGVVpiqjnJM0h1U9290+8Fz/QoGdJfpUPwbx+mljJVeeexnMpiWACh/cREk
 S2T5Wip4bj49BpyYII7SZ2o+NaPB7KY=
X-Authority-Info-Out: v=2.4 cv=Fa2iV5+6 c=1 sm=1 tr=0 ts=6b33c843
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=zMoZyIPnO1cA:10 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22
 a=H7SFQoNpLJNAuO5utOd4:22 a=NEAV23lmAAAA:8 a=8pPkeRSPHWNCbwSSGYIA:9
X-JNJ: AAAAAAABbejDCqGmbRYzLYL70wWaeQLO36mvSMgOypUDZUVOWjTEdHrrqC9ngm3pUcN0Lx
 Zzm2LwelXyPSe8zaxvhlrJdF3TNAqp7lWeRRSn2Vks+CYx2kbCDJonkU0Go52nf03QDimv
 Y/bWADQH86yekf4p3sxbm2qpso65blIdYJ71QWwzwT+21bYiSfg2oVVJldB9NlwsLiAPe8
 m/vUQ+ILd9HEA81gHCl2p6JLOJQ4SPGhYK8a+gVnfbJjAKdY2sClIkaVNQmqXAP2GDssLw
 QJGUsCEcok68xoK5GXeyKQkv8L7PTaz7G1PHhjXUAFyOTRcK2WG8uTYzWOf4Azf8wvhuck
 luRhFmhjg+zFu5B+d+sBeNNrN+5vHBjljnqy+uoieGJEjmV4WFGBf1DbhR4sHr+xwvR92+
 FouGCv6iGaEIslolnVKDKnIiEkw1x0Ja497v+ziSk57zhwjQLcmtPOLaHw6ghET6kxdZOu
 kU13Jj31E0gIw2FsQZHtBxa8wGsuTG8YMp6OoQALjZsTxKMz1Nd9QNFFN8f7zP3eysgWS2
 TlGWodoILhJB6VjuzhSmgkkEMhg2yt79jYc2MK3nqMT2QHPUy+LZXuMsOgcjbYC45qhEjS
 ON0gq6ad/H0fFZwo2/kcLlEnzvfze3HEnvoctyjBqsB5WpwPaumC8Z88lbTMC2SD8vN1YA
 XG4ojpIVfLyy1vUEtwXtaIFIjiaqZwzRn7Pf8rM+3pC2cB2KogZBwHK1kPLJr34L1Uw901
 TRgARl+VM1nt3e8GtZWe2Jv+QRjknJs7kz7k5iRo+T3BHaC0PQG/a25r+YT3Gst5WZFkDh
 gr//QUdonCnt6Bjc3mzdgyoOWG5BIEitXIXO93o/vKsXSVX+OvsmgREEL2aHFJdOFUwp6/
 4kVosZ/7aNy5d7xgRYILro1x6bZ0A3hurMoozgW1gOGXGXMZ8eJG6KaQGiyRrhgVwy50k8
 43zNSifK9WroQXq8TNX69nKt32u9sVhOPixI/9TDJ930UlEuQ+O8TtfrgsACA6aah/OTD9
 EX6yyZDQAidSJFOIshCGd04L3BgA1jxkke5rki6Xth0eCFbYvlcZU57t3YBzHhOYezFNcT
 /tIn2ljtvOMGszolpm+gU6iCzpVn6FSxB+Gl+Zaz0PIqVKOLGh1Vr0nOF1V7fPaCMD1uI8
 iZ4Zeng8bnpf931YJH2r6ocys1fDAgTquE8sCd4HGRKc5Jn1bXV4jVW4Eybep4ArRUDb5C
 fbbHa+h7oZU1X4ApWZ9Sjk9c5u2tW9wOQoU/Au+4O8K2XsZLK3rvU9z/ctZSyiFh53WWdN
 K6u531DpEba4di6NfhYA2bOQ==
X-Apple-Category-Label: MTAwOTY2NDY3NDc6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Hi Rong.

I have pushed some new commits onto my GitHub

Link here:
https://github.com/BoiledEggs18/linux/commits/lamparray-review/

It's 11 small commits, so you can squash them however. They cover your
comments on the scan order, idx, the struct layout, and having one
snoop per LampArray device, plus some of the smaller Sashiko findings
in hid-lamparray.c. I left the hidraw and hid-plugin ones to you.

On the ENE controller, holding each zone, unbinding with both held, and
sending out-of-range reports all work with nothing from KASAN or
lockdep. The bitmap, leak, and wrong lamp fixes are only from review
since I was unable to trigger them on my device.

I have two more questions yet again:
 - Should I use your new hid_get_feature_report() instead of my own
   read function? I think it would cover most of your comments on the
   raw request commit.
 - For per-lamparray quirks, how should a quirk say which lamparray
   device it's for?

After that, I'd like to fix the autonomous mode bug by bringing back
led_sysfs_disable() with a workqueue, if that sounds good to you.

Thanks,
Cristian Mazzotta
