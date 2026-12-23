Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030598;
	b=XN60X1B7JPmVpGioUV5h5uh91Tea6gWOQdiZZXtu9qdTfW2w6Y0JIJO4s/QSjiU1NKZA
	 oZCcNEXixGflgC0vRKnSei3T9AE4h3y+UNJcyxGkg66YFJe0/qcdCPh2wD87uIkhbyarN
	 /rk2La2fqvKO6R00ppq1phGZiku04eF6K3SpKqDiubDxYFtQDltKUwtrHVm+ZMfpdfENd
	 gehQs0TQoG8TtDLBVuTdR3MJbojom+JxsRpFciMJBLrAD4NtEOh+qRBtMzaZ/TdVfrR4K
	 iYWvJ+PjWVxVf9/exdrr35UYcuJXTsK3p8l0N2lub58bqWiAh1xnfMOHQ4m71+VOPLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xzUgEdxsORM+o8o2Ggn/+RaCy7yUox146TRa0KVShR8=;
	b=qh8qlnqW+RpWqD0M9zrk5gumdFOgWuVrrkiarb+Whz8fM2Cp6cwYSijz8PeRzL4XQth/
	 su90eqsQF1rBaYwGG6WZ7ZQdtL3Omqg2BjhIHDTGs14WkWETTZ/9GBkXWCG75QyyHPQ1f
	 6KASKptQXNibQENUAk8jGjDR8clPpQuUyuwo2TqX7lzXUwE31fwZr0lCePIx6imYh6DS5
	 MKB3IiczK2VnbCIIbF/1Q/U4WuJLISihQRc3/QjdC3kyoBK5FpPGPapYGDJNzbsp9vPhC
	 0MplJEb9QAreIJO4TQPnH6wXAh7yLJG6GIajFaXazYo4kKBZpnILgpUoNTgTQmh8y/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8lE0rUP;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217B6606A337
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 12:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217B6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8lE0rUP
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so3941814c88.1
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 04:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030596; x=1798635396; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xzUgEdxsORM+o8o2Ggn/+RaCy7yUox146TRa0KVShR8=;
        b=B8lE0rUPTXPYODv2Ob2oTk5Un/9ATfc0hbQYlMXTKb50/eMJZce7ITpy3dI+2GydOZ
         9Ya4vnXxuR7GkDaKYMVKANQOxAXPBm2rBP1C4YqgX6DJ7mY5nN9kTSf3h5EU/vEITT5S
         5jEW5YCfdGRPcEzz29nUEt7jZliSjmWEwZ8B1q6poW+eeUSKmQ/wV9UgTZ+7Qg4eqZkL
         x28PElUQ9FhKx4LC8IsyplzRI1SOc5Lx0CsauZFny/aLZmG966Nq6CM5Qgcn7gyX7GgP
         hR/c6xoAydKoriCrEJ+Om1p62ygP+IB3y8Ko7SftLJcFWB2xeMKljR8CmYwnluyEwLYB
         RQ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030596; x=1798635396;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xzUgEdxsORM+o8o2Ggn/+RaCy7yUox146TRa0KVShR8=;
        b=rez9/Mfm9VeHmym5mhOIfrZbFNBb+7NIlef+Zhzb5e94Ft4Wah94e9bO8zYiYjdAvA
         x0v8+wL0UtHm1OCTnJnsZ3enwpqYFZciXU6V2BzcvdIcoDUWp/IWJXvcZmsAtL5gCLtE
         sQI+Aiqn8ugkJcTyP/7BPkmk/DV/59dlcN9jycVanJup0CyocEa+KXVmRppGZFtTutjf
         YFNZtIBvQVoeXoEs4yCmQDacC4RncbY4AlLWUZPNSd6zyIvXe8ClVrtRH++Q+id2Axkz
         THled1ua7iqY4oPvyIHEEms883olBOF8rMP/mNARSKoyntjLdUgaPFiNUD1epP92Op4F
         AopA==
X-Forwarded-Encrypted: i=1; AL+hErHOUMEC9gcz4m33hOkisCgS12/TymH2MnzLUy+aO3Pu9mZ6y3+JwkEOQdJP5hNNg1iEBqbwzU2uzbqyVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpvjwxZnLDJZmt/qvrWke9c/7CFv9q+LOUhjnnfaUFCm0WzYHR
	prfZ2WMIKQvYbS885zo3YVw2vhWVtqgZhcmpOc4vj1dmWu6BSNsCoTUi
X-Gm-Gg: AZFdTZf6jr/+8lpbCSdGOBl783eoAHYuRdj+wHfH2XBfqIQ6gQWPWimrPifxdVdFWaw
	GaC3pQRw4aExvoPmIrAcfVM+eDrNcBp18iVLZXr+S56f5lCbsocCJTXGengAJDhJ6Cfb/G3FgUI
	ppmF0pLObtm91kQJEeYKwx3JvYIDyKuNj1EuO6b3GLLdVe2stfeHG6MBgRzU06oqoCAq2ZvTZx5
	pTy3E4KKmsV5OkzVjKXS5l8DRI8oTh0ekjPL69O1+Oi0IymCqzE/8eObiID8n4jn7R6VuXEGSNr
	IU88UpQs5+EE/9r86WMigbcLSz6uiag4TE8rq/rfa/hjkRjq/Kse9CKK1zqrsxDi9CbuoH1Rr8z
	7ZWF/Dpc2P3G8pwt5ELQdeympYrk60b9qNVMkVhEl1lv3Q1Ct2bp7jrzpT6iuI5SUT+S9CXuh/r
	Kr105FZoHw2QZ/1NnNA+dcYfj9m9beIG9ZzbeIuk+ZT9fHEUyzh0IB5fr+dGpwlZ8lZQA4xf4MD
	QreRz25fPidSv2TJsaIlkPkp4Oi8AlaGuBgqnmZm2dpGDJDU+5w7eD88VIc9tHQTxBQmrFhwNLd
	Kw5UANw99A5uGBxzkE9qQ5ihq6ZMpf0/Q9Pmw7YTE2NkFhBYnY/bJRUKBHQJcv+6YX3OvQ==
X-Received: by 2002:a05:7022:b197:20b0:1c4:c660:e07a with SMTP id a92af1059eb24-1c9b7413ecamr5214840c88.10.1798030596413;
        Wed, 23 Dec 2026 04:56:36 -0800 (PST)
Received: from localhost ([154.21.93.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm41666818c88.7.2026.12.23.04.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:56:35 -0800 (PST)
Date: Wed, 23 Dec 2026 20:54:52 +0800
From: Yao Yuan <yaoyuan0329os@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: me@maltehorst.com, Malte Horst <maltehorst@gmail.com>, 
	yaoyuan@linux.alibaba.com, Vishnu Sankar <vishnuocv@gmail.com>, 
	Vishnu Sankar <vsankar@lenovo.com>, linux-input@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume
 on ThinkPad T14 Gen 5 AMD
Message-ID: <ayvCnJqhvauuU9Jm@sapienza>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
 <324b70e749adbbe5ef17c000013d4c89@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <324b70e749adbbe5ef17c000013d4c89@gmail.com>

On Sun, Dec 20, 2026 at 10:05:11PM -0800, Dmitry Torokhov wrote:
> Hi Malte,
>
> On Sat, Dec 19, 2026 at 03:23:34PM +0100, Malte Horst wrote:
> > On 7.3.7:
> >
> >      psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> >      input: PS/2 Logitech Mouse
> >
> > On 7.3.8:
> >
> >      psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1,
> > buttons: 3/3
> >      input: TPPS/2 JYT_NDT TrackPoint
> >
> > After an affected resume, the kernel repeatedly reports:
> >
> >      psmouse serio1: TrackPoint at isa0060/serio1/input0 lost
> > synchronization, throwing 2 bytes away.
> >      psmouse serio1: resync failed, issuing reconnect request
> >
> > Unbinding and rebinding the device restores full functionality:
> >
> >      echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
> >      sleep 1
> >      echo serio1 > /sys/bus/serio/drivers/psmouse/bind
> ...
> > I'm happy to provide additional logs or perform targeted tests.
>
> On 7.3.7 the TrackPoint fell back to a bare PS/2 mouse without a custom
> reconnect handler, so every resume went through psmouse_reset() and
> psmouse_probe(). With ce8010f11f3e it now uses trackpoint_reconnect(),
> which does not reset or disable the device before issuing TrackPoint
> commands (and skips trackpoint_power_on_reset() on non-IBM variants).
> That would also explain why resync-triggered reconnects stay stuck while
> unbinding and rebinding recovers it.
>
> Could you please capture a dmesg log with i8042.debug=1 across a failing
> s2idle resume on 7.3.8 so we can see the PS/2 traffic on the wire? You
> can also toggle it at runtime via /sys/module/i8042/parameters/debug.
>
> If you can build a test kernel, could you also give the patch below a
> spin and let us know if resetting the device in trackpoint_reconnect()
> fixes it?

Sorry for late reply.

In my side (Thinkpad X14 Gen1) the trackpoint works well after s2idle, but after dmesg
I can find below log


[12271.402262] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
[117354.368243] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
[291689.035698] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.

in total 220 s2idle:

dmesg | grep -i s2idle | wc
    220    1542   11854

about ~1% rate in total 220 s2idle.

Let me also apply your below patch to have a try, but due to the low rate I need
more time to stabilize the result.

>
> Thanks.
>
> diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
> --- a/drivers/input/mouse/trackpoint.c
> +++ b/drivers/input/mouse/trackpoint.c
> @@ -383,6 +383,8 @@ static int trackpoint_reconnect(struct psmouse *psmouse)
>  	int error;
>  	bool was_reset;
>
> +	psmouse_reset(psmouse);
> +
>  	error = trackpoint_start_protocol(psmouse, NULL, NULL);
>  	if (error)
>  		return error;
>
> --
> Dmitry
