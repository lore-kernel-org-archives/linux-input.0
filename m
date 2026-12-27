Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798349573;
	b=ZDc7SygHfbmTlRaIUeAYaiUFSunotczBI5ErroxO5/zIN7G3EwSiYUuRA7cznf22+4jC
	 RAPV9fwQjJu8mTlxslIUEykB2FjAAfMGa0RC0mg8y1TYYiYFp8n1TxLHSc3JOGeKgifzV
	 Puwak154rJT7UulrKx3EpVIfVbkw/662uMGLhRbGbd9rqB2jwZlxJSqzCR0E01QxyXCdy
	 Ees10WTA5jT/VqTAQSd03f6zujAfPhRiB2RegAc+0jI+fcwX1lKsSMbSEs7Y4LPJZ2h7v
	 vmiRg2WSkuSWtU/42cie+5iotD7QhkASA8XrFVJrU8Lyz21tp/4rsRMlKXz61TImCNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798349573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition;
	bh=Xl8zYHhF9HDNzHsDFXXdATJ/camLhcCn1xHRdH5x/ls=;
	b=LUbfb43treloYvdeSatIVvTMgIK3tvSjutfJAarn5wSVmJHqMxMv/sKB1DDhVaj57cEU
	 InDveKGPnjVX13TPphDt+6xxe9qFYsgvBhdlGhHfOQk/Dtc1D0nvoFUdI1kH4dY+3qrv0
	 3DX6goPDWaAtuSYp+0moJpzI1Ool0ibJ3skHIbLlYkc6SgKfMuTTLPGNYGFhibSPIim48
	 2vNK5xrw8rD64Es1Zg03OmuJ+mIVAzwrVXlLtFqiGTXXiSrqfamt8R0Ajp10iPVZDxj0E
	 L+hFLaAod9a6e/LYJSLeOLutxYRTe5+Gvisc4m9FPGWHdvxKVuu1hGPShnXzy+i7kHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edbBX8JP;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C23606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 05:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edbBX8JP
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so7306735eec.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 21:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798349572; x=1798954372; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xl8zYHhF9HDNzHsDFXXdATJ/camLhcCn1xHRdH5x/ls=;
        b=edbBX8JPNiV++eGyD8cH/HLa3Q45Jg+GcnX0Usj86EmRyCHx/i76cJCSRPi3BpaM91
         GlT4mSmxy7q5MJ28kAeNNtn7Gv2+PaqRpwqAFp+9G0N93C7lj7IDpwaqoQfSv0vbNohO
         fQ5vXJrUqni9t8n1ndgUL65lBkwXDiuXhLI3neUuW+XgsTFH9eZ+YV6iIL/UL73rCgyd
         p3uH5DvB5FRKTCIzmDCEre6XESnQ8MZTDdg9+UYiVpY9lnpWcutTd6rNLNhYN4ncuZDL
         RwdU16I6PH9gI6ZRc9PU2eZCg6McUPdS4mOh3rNt6D/z/4ChBiWC7j/WEsA54l1fNqJR
         Ah+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798349572; x=1798954372;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Xl8zYHhF9HDNzHsDFXXdATJ/camLhcCn1xHRdH5x/ls=;
        b=VGubtZsRvzLFjk4IWu8wVo0qNZcfvsL3mFhG/urNH6Z83t2CHB08Qdh4F5DyNkNHHM
         TP867DzSRnTE/XinB6+ddAMenQnZYRy6uOPjcefcgBqVpIRhwUua/obQUMepI1ndajD1
         ErkY9SmqeiW+uIFC5+/PSRbP2k+QQXSI016v5nEp45DaGQKoQ9IyQWqmgCu40BIOKYju
         hsqRJCpGX4sQDz8uRpuEKundP3Dmv7MkhJWlfEsp3DrfKfu7t/+OZRuCdSG9bEp2AdMr
         WYI5BRE0ZZUy3MS+D9Z7JUSvnRRgyrEZQWsKVnFJ7eljN4f28Rm5TP01Cxwd1+lBnUWd
         V/AQ==
X-Gm-Message-State: AB4q+uHpLxwTskDn0XT4U1mhi3sWXv5rX1QpkwxPZd16OuAkiKL2z0of
	DsLDCrJljOWNop9q/Xh0ujU67NhUgFplhbsiJwThxA77fXdobUgxFnXb
X-Gm-Gg: AZFdTZeYfQhRVuB4LP4ilVRywIsVpeJEA6w+7QzunPHisw0zcEFIgCabQ2imMuJC6Rl
	MhntdTU4ym+s79mMnPjFRvcIkCBd0RBEd8OLv2l0EoIEHh/B6VSN2SX4RkfePrdqsDUkQEmS1zl
	QlffFtqD4Kfg3FsOeTJGQaZCs61+0BGdJKLVGFCq1Yi3j2WssoF/adDM6YSFrNk4Jt6zv0cEKcr
	9ASksGnNfkD8X4PehJbezT8KX5lKj4zkm8xlUHLgTaSmppEIAns+9eTmejUGtrOSusWecAT76nm
	4T07h9NiaxMJevMhknQYbZ7m9ddJFN1KihoNHpRr9N6f5kcZFp3ayI4/waaaD8eXsRvHnCQuZa6
	TLdXRLtCTRiBx+pg54zMHxwI8/bv1M4jvzdpSYAjJKB1C6OiFUCuAHatdZsu8vE62uxIRUYYaLn
	ri5dfIC0zXlim66XgAYOFOEMeJpCl100qesmod4JDxvaa2WfAIRBbwNi2gB5YjF4ObyIcCVanCo
	XnB+5Sq/fW07x2/c/oSDYWSgDv3CrlbOkfylYACboruHCsIRQkENropDEUJOCxoLP2JEklt92RI
	pJ4/15Eo/Ej3F5jqZIVwkvesBBwzwu4OBM1Nos1jJUZ8yTSSHvDnzkZNN8/L4GgXP0HwBN5/1Zx
	sB+4nlMugkHw/U8I=
X-Received: by 2002:a05:7301:3c0c:b0:38a:c31b:a06d with SMTP id 5a478bee46e88-38b278d0a86mr23619623eec.7.1798349571649;
        Sat, 26 Dec 2026 21:32:51 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm16887181eec.21.2026.12.26.21.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:32:50 -0800 (PST)
Date: Sat, 26 Dec 2026 21:32:49 -0800
Message-ID: <9e8992aebd27c2254f560d99f1f4d024@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Joan Maillard <joan.md@proton.me>
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - drop truncated Xbox 360 input reports
In-Reply-To: <20261120-xpad-truncated-v1-1-74514e0498c3@proton.me>
References: <20261120-xpad-truncated-v1-1-74514e0498c3@proton.me>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Joan,

On Fri, Nov 20, 2026 at 12:47:19AM +0100, Joan Maillard via B4 Relay wrote:
> From: Joan Maillard <joan.md@proton.me>
>
> The GuliKit KingKong3 Max (NS39, firmware V5.9) enumerates as a wired
> Xbox 360 controller (045e:028e, manufacturer string "Guli") and
> occasionally sends truncated input reports. This leads to intrusive
> phantom inputs behaving like fast and repeated keypresses, making the
> controller unusable while wired.
>
> A usbmon capture over 150 seconds with no buttons pressed contained 156957
> regular 20-byte reports, 3012 transfers that failed with -EOVERFLOW,
> 362 zero-length packets and 284 truncated packets of 6 to 19 bytes,
> mostly 16. Every truncated packet arrived within a burst of -EOVERFLOW
> errors, most of them directly after one, so the pad appears to
> occasionally send oversized transfers of which only a fragment
> gets through. Most of the 16-byte packets are the previous report
> with its first four bytes missing. For example:
>
>   20 bytes: 00 14 00 00 00 00 67 01 87 01 47 ff 57 ff 00 00 00 00 00 00
>   16 bytes:             00 00 67 01 87 01 47 ff 57 ff 00 00 00 00 00 00
>
> xpad360_process_packet() only checks that byte 0 is 0x00, which such a
> packet often passes, so the stick values are parsed as buttons and
> triggers. With the stick above at rest, userspace sees D-pad left, Back,
> left stick click and LB pressed, with the left trigger at 135. The
> truncated packets come in bursts, so the phantom presses repeat at about
> 50 Hz for a few hundred milliseconds. The same pad shows no phantom
> inputs on Windows.
>
> Byte 1 of an Xbox 360 input report holds the report length (0x14). Drop
> input reports that are shorter than the 14 bytes the parser reads, or
> shorter than the length they declare. This leaves complete reports
> untouched and does not affect non-input packets, which are already
> ignored.
>
> A bug report was also sent to the manufacturer GuliKit.
>
> The diagnosis (analysis of evtest logs and the usbmon capture), the fix
> and a first draft of this changelog were produced with the help of an AI
> assistant (Claude Opus 5.5 by Anthropic). I reviewed and tested the change.
>
> Signed-off-by: Joan Maillard <joan.md@proton.me>

I added an early "if (!len) return true;" check in
xpad360_is_truncated() so zero-length packets do not read stale data[0]
from the previous transfer, and applied to next.

Thanks.

-- 
Dmitry
