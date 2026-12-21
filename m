Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833114;
	b=UjG4/uKCeVmLkgymL9vVUgf/oiQhYIjRSjv3SlpLivyIGeOuYF4YZ7SvdCeg9bygnx55
	 Oh3zA07hw5nWIv/WvNGlh/3vI/J+MGqenVpp313gIUR+V23BIBnf7QGfjEDI77FyoBluU
	 61DZVpjI4YqQAX38iQqIZrR09smjU0rRjCr7w1Ai/kiqGUmKS0unT3PIC8rjkBzqijjwr
	 2PFOQCBTgXBMolxpXlxyXNbY4RHe72jldmTsk/KrG2pJBKGMoZgbTI5shBH5UHEo9Fl77
	 J/xntau1ozMJpI7u3rxiwRA8J4wTqgPRId+Nb4YYhE+Oe6bMiyrX639Po8JEihdnY1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=t6/n0IDz9wLqR9D/O5Iu2HSzzUL+6kEra7GX2vUVaj4=;
	b=uwZ62K8VeSu/0K3aEQ8HXU3qOTcMKBumGWdAovN/0Z1+gSd8/PyaUqs3d83/+A9PyXbH
	 CRJ2AdSqpMSYW8nZrWEoXDoWTtPgnhEJh+4+hy7VfPheKxJ/TnSPvvQMNkCShpBYG5C+G
	 dKVrRklk6ovEsCgLrHm3dSUp16ia7TTuSXuY8AimuYK7XGypDMvmsxAXyXmXuRCvTgVD2
	 1d110mFwJ3KZQBXmzi1Ml7i7R+Fkj1G69D5EGzsBYSK1QGupFPdp2qY3ikrnvyZ/AukzG
	 E0y09ts/UDYHHRV77Uo5LrLXuSyndn04qPojCsuxc0WH5EbUZPw7GUzfD3QiThpVYMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKrqzFVQ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A537606A333
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 06:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A537606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKrqzFVQ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab58f2d41so1930965eec.0
        for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 22:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833113; x=1798437913; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t6/n0IDz9wLqR9D/O5Iu2HSzzUL+6kEra7GX2vUVaj4=;
        b=BKrqzFVQ/3qpI4EifIiwfpiTttvvdbB2KcoKs78EgvEEkfzmzVHwenzKdVaE7HKuHS
         kyocY55yOGVa/duAzGr+Y6ZidXCGaxIXUodw3H9nSX44Aj4pa/AzhU5LKLAcdudv9brB
         o5H82xOSGI6WRh3K/g3Sa1CZ7cXAoHFOjNUVqDiosGMLPr84XLh9+usbuYxg4WKogDqj
         rq5Rzo1lKLoQb0d/SRadE4mfMIdC5uXdjFHgWMU9XUQQAHWR7+/vXGYHS/3puog6MoCP
         DwbGMwmqbE8r1bLJNhk5ZJ7U6A+63J+6GPldqKxTD36jG6qj2DQScgOySN/DKbxF5gn3
         xLJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833113; x=1798437913;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=t6/n0IDz9wLqR9D/O5Iu2HSzzUL+6kEra7GX2vUVaj4=;
        b=aU3N7siaR1kb1jsdhNcHvLY5jfhGxoAFDDeBoiTwZNxhRAMwf/5yofrr1GcHNcxkgV
         D4eWJgzf3p3L21yZVxG47AHzsTEI86f2lwDNfNsHGX9WPlkeg4PRtG0H3TGL8zAk2I8B
         dUt7cb4/hnCUKPXhS72mqMN57jnx8r+TkIYbpZc29hZ5wCTOMic8kPBd0R0P1pXpEUmL
         gE6dB+lkOIEiUI/3gKfO44hcfY5FWM5FYk0MvLHdH2JxpatonSoIoVlGFShf2xg9k1g4
         hDHzvfa+MxatJS2BmLRYmK5zGPRFvDM5rn1fk+Mc7F996stLO3L7LZkdOR2OLq8nWLae
         DxNA==
X-Forwarded-Encrypted: i=1; AL+hErFI/eZNZ4++WXMGaX2XtgA+whTMkAd/uN8+5egCjs8vmwNQaGKqYUefWhRdOLhf1D0tDao+rr+ek64mAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEa6DwCn3tj1MFY0bpL6f1GcBBHKzafCeDsjzLjbeV/qwZSGsP
	e4Z8cWDWzkFIZa068liqWitRVknRXgxZ1pdMBifglvd5/NzfFM7JB6pJ
X-Gm-Gg: AZFdTZe5b7iE/mM5JcZ/ZXwSjTHgjUgDsruNZWHNOnKwWqhNcMQrPMHHDcY4/equBFO
	jcUc63MKL+uDpNKnti9TcSbYk9zzPe40X8HSF/xkkNkZehgrxjRp4UXEedAq5LnG5NB0Hz6PpmY
	oNKnIl6zrmTgrIW4nGhBnGlN+xJDag6nhasigGWLFWvjF5zSV1urcwy21ofPVNO2lKsGyDdHbPG
	JWM5+AiV2c+kk7nnCnP6nKPJb0ZSySQugioBsbu6MyH7u95Hs+iKfNKYJJpEqPU67H4r18PBCpU
	sOF+fkhyJHWkIpbn6UM/IIVNtRVcRMQedVzKQtIFc5oQMnRhsIj+rAeRtBZlv4fw+Nxj4WoZj8T
	j3q4b6Ut3/8N5LEsP/HbIXbF+X3btFnRkNfNb3ykGrbD54bw8t84W4z3OQu5fAdbD/8p7TwO+IB
	0K1WghcChpDW2DLS1YhShZcl+IOoAoFWcFhjxXwOQ7LHZV92t1lfGjpv92GxTCYGRhEIENxOEIM
	QUkB7sVUdcpMPwqWDzx5Id5UZskVx4uFbQoNjVCyaAKzp6Krv5QNziZ1YLEDm1Ps30k665tFXvQ
	6to21QFSe+TZt8uVIswMFuw59i6CBPLaMG8xTQZGSF2UvDuW6kMIXo2Tkfx++jWM7oFAlcjCiGm
	OhiGBBc6pzPBX0D8=
X-Received: by 2002:a05:7300:545:b0:387:cb1:2214 with SMTP id 5a478bee46e88-38a9a3adfb8mr10244511eec.22.1797833112706;
        Sun, 20 Dec 2026 22:05:12 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a39374bsm21587021eec.25.2026.12.20.22.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:05:12 -0800 (PST)
Date: Sun, 20 Dec 2026 22:05:11 -0800
Message-ID: <324b70e749adbbe5ef17c000013d4c89@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: me@maltehorst.com
Cc: Malte Horst <maltehorst@gmail.com>,
	Yuan Yao <yaoyuan0329os@gmail.com>,
	yaoyuan@linux.alibaba.com,
	Vishnu Sankar <vishnuocv@gmail.com>,
	Vishnu Sankar <vsankar@lenovo.com>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume on ThinkPad T14 Gen 5 AMD
In-Reply-To: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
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

Hi Malte,

On Sat, Dec 19, 2026 at 03:23:34PM +0100, Malte Horst wrote:
> On 7.3.7:
>
>      psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
>      input: PS/2 Logitech Mouse
>
> On 7.3.8:
>
>      psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1, 
> buttons: 3/3
>      input: TPPS/2 JYT_NDT TrackPoint
>
> After an affected resume, the kernel repeatedly reports:
>
>      psmouse serio1: TrackPoint at isa0060/serio1/input0 lost 
> synchronization, throwing 2 bytes away.
>      psmouse serio1: resync failed, issuing reconnect request
>
> Unbinding and rebinding the device restores full functionality:
>
>      echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
>      sleep 1
>      echo serio1 > /sys/bus/serio/drivers/psmouse/bind
...
> I'm happy to provide additional logs or perform targeted tests.

On 7.3.7 the TrackPoint fell back to a bare PS/2 mouse without a custom
reconnect handler, so every resume went through psmouse_reset() and
psmouse_probe(). With ce8010f11f3e it now uses trackpoint_reconnect(),
which does not reset or disable the device before issuing TrackPoint
commands (and skips trackpoint_power_on_reset() on non-IBM variants).
That would also explain why resync-triggered reconnects stay stuck while
unbinding and rebinding recovers it.

Could you please capture a dmesg log with i8042.debug=1 across a failing
s2idle resume on 7.3.8 so we can see the PS/2 traffic on the wire? You
can also toggle it at runtime via /sys/module/i8042/parameters/debug.

If you can build a test kernel, could you also give the patch below a
spin and let us know if resetting the device in trackpoint_reconnect()
fixes it?

Thanks.

diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
--- a/drivers/input/mouse/trackpoint.c
+++ b/drivers/input/mouse/trackpoint.c
@@ -383,6 +383,8 @@ static int trackpoint_reconnect(struct psmouse *psmouse)
 	int error;
 	bool was_reset;
 
+	psmouse_reset(psmouse);
+
 	error = trackpoint_start_protocol(psmouse, NULL, NULL);
 	if (error)
 		return error;

-- 
Dmitry
