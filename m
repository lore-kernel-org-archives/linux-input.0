Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690219;
	b=OAGBQNwQ2Ok3CKIaflNHB0m7ElXzmDDBtCOUJ9kahxqirxCASr8B6HvaMK8SYGtt9gHf
	 HyDcWa/ixxzCBHl1LBnPrvUWH2y7XBlT9rfVjtQVDhn/jgTyI8iv14RnVKimOwQZMbdqY
	 dMZXUro1BbX/W0NlUg+FAFoLkB6svd1phnja5ztyZE6F9TbadBWl6wmDOdixUXP7jliMf
	 rqPP+U/tFZ1D4oSiX06cek9php/Ta4sGnyn4Th3pUrjTadoa+FnopHBzH6Haft+QraMmM
	 Pk2VE0j3aBThBs1b9Q+XOCy10NE9JIZqRpzWAo/t6Ray4jRMxPjOrH13adodksIGfig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:Cc:
	 Reply-To:From:Subject;
	bh=rHag1BD7gGBy3jPgg4Jxe1+4XXISdLpGKS6bFNudp/E=;
	b=gD9q+VqVavqBpNt4rvcWypWyK+TOVCsUFe5LP5m0TT8udES8b1vsBWuPhsfIScNMZKLd
	 EnHeKOs8Ur7Yh/IjDK4cuPB0evvCZ0Y03s2X16T07U6yPpxvBcNqA0eeox6GTNf+RtD0N
	 bwJ8OiMKsgIWxKbAkOVt36o37ijIzZzYtO9Fd3hsgVc1lssaooYj+QjoDTJ01W0qb6Q5Y
	 If6U9Nv/2Ipu+h4INdx0AGkygnhWxXRMilwaw3wV/fHNlryI7io9J2wrzxVAsRoSvZgS6
	 oK3iU/pPgvvjHg3nZAlnDxmJJt/K7vgvB0y0xaE+EqgMP45dCpIYG5YOfF0Bt9t3fMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w4n/ZZaq";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648A9606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 14:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4n/ZZaq
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso239316f8f.0
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 06:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797690218; x=1798295018; darn=vger.kernel.org;
        h=subject:from:reply-to:cc:to:content-language:user-agent
         :mime-version:date:message-id:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHag1BD7gGBy3jPgg4Jxe1+4XXISdLpGKS6bFNudp/E=;
        b=w4n/ZZaqb56WfSTj91ro/Q+2jdG/jgnbwUR3IUFXLerweYTK5BrzAQggucpKyQ2Gu+
         CddKGw/KvUqxR33vW0PKZTKTUU46m2ihaOXPhGAAxT0LMcoOSkQGrnwkF7dYBGd6O/41
         J/rP0g9WEwQY9iTyp0KA/h74wC/VKrSKSUKQnKHIHDcnhObqKPiu4Y+UKwx2lM9YN9KX
         I83GePm2t0rEBSbrOdS2AJJJ85xNCfrs0Q1EYIe9gyP0azuCzEaBWdkJgrWkJhKhN1jR
         LAS3w2hAO6JHtwtg5fWgWw7Pi2an/lrjfnwZJkQQPmAeNlNCVW8D4rwkmCqwVj5VT0im
         TJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797690218; x=1798295018;
        h=subject:from:reply-to:cc:to:content-language:user-agent
         :mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rHag1BD7gGBy3jPgg4Jxe1+4XXISdLpGKS6bFNudp/E=;
        b=AkM5DD/z6kqEUBKS4Laijf0NYI0g3O/cv/xUB5wTj3iU6ARGs+BbnSOVJ5z6kKk3+R
         M2aBd0SlP4U3tkGHXmpJ0YrknnpELby3Dbq4Qn37MnwUXtCp8x6SsqI0eQd8BZ62t+36
         TcX2lRDwlhr0A2xpnj2ybk8obK1fjCmFnt4q55WX9dspKIB4MebVkm/gWIbCVk27Z0HB
         WPU1X93DrUW1lk8Cqb/bREIIgoqBuWl/LdmrlRADo8y8zq84ONj6W4gK1wtBeoyE1M4w
         KbRY2P7MEKZt2J0gLGOrx7TzhXjmn3GkRP7kvzxSLSmK0x4EUeUA0ay2aVQiCRcYJAeP
         7/DQ==
X-Gm-Message-State: AB4q+uFEE8uwMfmVejmxF5k6uGcaFlM92TXQvnAr8uD2CMYUWu6PxSMu
	CegSNd2tqs2qBL/y+3UY7Tdf+9bBg69yFb5Q8v1XawPWwLN6ZAzFGfvseknQGC6m
X-Gm-Gg: AZFdTZfx1/oHuajRanng8XMpd5gNbNyivv9Hgwfj2sfnf7dwZdVI50ijCpGzxfdvWEl
	0desFi7GFUDOVDLtI22Nr2CwjAEZrzFl89RxmCpnMZVFNzVCguK5Izd86SZ8tZNhNT1a8rVESbp
	0oDQCtekfxwfXTHwnd+WNDMNXolIBq8Dqu4bm3ExDP2u/jkg7Cvip7w/UXxVPUxTWgQYhtTyphh
	eMDOhhOwVeTxRhXhyzLa85JWuSZzhlFAQzJvIEKH5FLPbw9fTduV/0lPAOjeClRfmf/2rX+VrYr
	cZUd40gU13d2Dfjs8ip5e0SuB6uYnWQtWxsAiLKwfj8idA5UGnUXm0Vy/lqkLn3Cuu9gvlyQ63U
	Qgjux0xP594My55TWnyrQg91uSZpDdA9WovvrKorSC02kfqztBWgu2+9xhf7pcsGO3Xb9hJ0qxy
	7nkEx762VQ7R/ltMxqUfcQv9/sX72vLdD3lQP/TTOqCTmEZgDr6rc7t3AmJdq/g5TVu6mQ7pF+z
	opJZGzyFPhM8ddziFGF8Z7VDQPHm2IQlsLwFOFtFbsSR5e/kIXSbtAyEahxpHTiwkbcCm/rnpBe
	E29UvUAJO9dgaPoh/YgzCbuGVn00bX8lJLaYvqUpnaMj0B2MICluxFI3r3igW/8aCnSNbWdWfo5
	qFBxdWr1S6dA0F5M+b6LfVCcT74rz9BONFgzDtHvouGqj6A==
X-Received: by 2002:a05:6000:454c:b0:4a7:45a2:ec26 with SMTP id ffacd0b85a97d-4eee300ead6mr2171355f8f.16.1797690217672;
        Sat, 19 Dec 2026 06:23:37 -0800 (PST)
Received: from [100.64.0.4] (ip-005-056-224-151.um04.pools.vodafone-ip.de. [5.56.224.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm777175f8f.44.2026.12.19.06.23.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 06:23:37 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------cU42GeoFRysy013oKy3ywltK"
Message-ID: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
Date: Sat, 19 Dec 2026 15:23:34 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-MW, de-DE
To: linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org, yaoyuan@linux.alibaba.com, me@maltehorst.com
Reply-To: me@maltehorst.com
From: Malte Horst <maltehorst@gmail.com>
Subject: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume on
 ThinkPad T14 Gen 5 AMD

This is a multi-part message in MIME format.
--------------cU42GeoFRysy013oKy3ywltK
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

Since upgrading from Linux 7.3.7 to 7.3.8, the TrackPoint and its three 
physical buttons intermittently stop working after resuming from suspend.

System information:
- Lenovo ThinkPad T14 Gen 5 AMD (BIOS R2LET43W (1.24 ))
- openSUSE Tumbleweed
- Last known good: 7.3.7-1-default
- First known bad: 7.3.8-1-default
- Suspend mode: s2idle
- serio1 firmware_id: PNP: LEN0329 PNP0f13

The TrackPoint identification changed between these kernel versions.

On 7.3.7:

     psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
     input: PS/2 Logitech Mouse

On 7.3.8:

     psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1, 
buttons: 3/3
     input: TPPS/2 JYT_NDT TrackPoint

After an affected resume, the kernel repeatedly reports:

     psmouse serio1: TrackPoint at isa0060/serio1/input0 lost 
synchronization, throwing 2 bytes away.
     psmouse serio1: resync failed, issuing reconnect request

Unbinding and rebinding the device restores full functionality:

     echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
     sleep 1
     echo serio1 > /sys/bus/serio/drivers/psmouse/bind

My journal contains 10+ suspend/resume cycles on 7.3.7 without 
synchronization errors and multiple failures exclusively on 7.3.8.

I suspect commit ce8010f11f3ea ("Input: trackpoint - add new TP JYT_NDT 
device variant id 7"), as the regression coincides with the change in 
device identification. However, I have not tested reverting this commit.

I currently use a systemd service to rebind the device after resume as a 
workaround.

I'm happy to provide additional logs or perform targeted tests.

#regzbot introduced: v7.3.7..v7.3.8

Best regards,
Malte
--------------cU42GeoFRysy013oKy3ywltK
Content-Type: text/plain; charset=UTF-8; name="trackpoint-boot-14.txt"
Content-Disposition: attachment; filename="trackpoint-boot-14.txt"
Content-Transfer-Encoding: base64

RGV6IDEwIDE4OjIwOjUzIHBhcnRpY2xlLTg3MTMtYTNlMyBrZXJuZWw6IExpbnV4IHZlcnNp
b24gNy4zLjctMS1kZWZhdWx0IChnZWVrb0BidWlsZGhvc3QpIChnY2MgKFNVU0UgTGludXgp
IDE2LjIuMSAyMDI2MTEwNiwgR05VIGxkIChHTlUgQmludXRpbHM7IG9wZW5TVVNFIFR1bWJs
ZXdlZWQpIDIuNDcuMC4yMDI2MDkyMS0zKSAjMSBTTVAgUFJFRU1QVF9EWU5BTUlDIE1vbiBO
b3YgMzAgMjA6MDI6NTMgVVRDIDIwMjYgKDUwN2E0NWMpCkRleiAxMCAxODoyMDo1MyBwYXJ0
aWNsZS04NzEzLWEzZTMga2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRl
Y3RlZCB1bmtub3duIExvZ2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDEwIDE4OjIwOjU0IHBh
cnRpY2xlLTg3MTMtYTNlMyBrZXJuZWw6IGlucHV0OiBQUy8yIExvZ2l0ZWNoIE1vdXNlIGFz
IC9kZXZpY2VzL3BsYXRmb3JtL2k4MDQyL3NlcmlvMS9pbnB1dC9pbnB1dDIKRGV6IDEwIDE4
OjM3OjI1IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkKRGV6
IDEwIDE4OjU3OjIxIHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXogMTAg
MTg6NTc6MjIgdGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBE
ZXRlY3RlZCB1bmtub3duIExvZ2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDEwIDE5OjE1OjU1
IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkKRGV6IDEwIDE5
OjQ0OjA5IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXogMTAgMTk6NDQ6
MTAgdGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRlY3Rl
ZCB1bmtub3duIExvZ2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDEwIDIwOjAzOjUyIHRoaW5r
cGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkKRGV6IDEwIDIwOjA1OjUw
IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXogMTAgMjA6MDU6NTEgdGhp
bmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRlY3RlZCB1bmtu
b3duIExvZ2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDEwIDIwOjA5OjM2IHRoaW5rcGFkIGtl
cm5lbDogUE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkKRGV6IDExIDE5OjEzOjM3IHRoaW5r
cGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXogMTEgMTk6MTM6MzcgdGhpbmtwYWQg
a2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRlY3RlZCB1bmtub3duIExv
Z2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDExIDE5OjEzOjM3IHRoaW5rcGFkIGtlcm5lbDog
UE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkKRGV6IDExIDE5OjEzOjQzIHRoaW5rcGFkIGtl
cm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXogMTEgMTk6MTM6NDMgdGhpbmtwYWQga2VybmVs
OiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRlY3RlZCB1bmtub3duIExvZ2l0ZWNo
IG1vdXNlIG1vZGVsIDQK
--------------cU42GeoFRysy013oKy3ywltK
Content-Type: text/plain; charset=UTF-8; name="trackpoint-boot-7.txt"
Content-Disposition: attachment; filename="trackpoint-boot-7.txt"
Content-Transfer-Encoding: base64

RGV6IDE0IDE4OjE0OjMwIHBhcnRpY2xlLWI1ZGQtMWNkMCBrZXJuZWw6IExpbnV4IHZlcnNp
b24gNy4zLjgtMS1kZWZhdWx0IChnZWVrb0BidWlsZGhvc3QpIChnY2MgKFNVU0UgTGludXgp
IDE2LjIuMSAyMDI2MTEwNiwgR05VIGxkIChHTlUgQmludXRpbHM7IG9wZW5TVVNFIFR1bWJs
ZXdlZWQpIDIuNDcuMC4yMDI2MDkyMS0zKSAjMSBTTVAgUFJFRU1QVF9EWU5BTUlDIE1vbiBE
ZWMgIDcgMDc6NTA6NTUgVVRDIDIwMjYgKDg5NmNmNWYpCkRleiAxNCAxODoxNDozMCBwYXJ0
aWNsZS1iNWRkLTFjZDAga2VybmVsOiBwc21vdXNlIHNlcmlvMTogbG9naXBzMnBwOiBEZXRl
Y3RlZCB1bmtub3duIExvZ2l0ZWNoIG1vdXNlIG1vZGVsIDQKRGV6IDE0IDE4OjE0OjMxIHBh
cnRpY2xlLWI1ZGQtMWNkMCBrZXJuZWw6IHBzbW91c2Ugc2VyaW8xOiB0cmFja3BvaW50OiBK
WVRfTkRUIFRyYWNrUG9pbnQgZmlybXdhcmU6IDB4YTEsIGJ1dHRvbnM6IDMvMwpEZXogMTQg
MTg6MTQ6MzEgcGFydGljbGUtYjVkZC0xY2QwIGtlcm5lbDogaW5wdXQ6IFRQUFMvMiBKWVRf
TkRUIFRyYWNrUG9pbnQgYXMgL2RldmljZXMvcGxhdGZvcm0vaTgwNDIvc2VyaW8xL2lucHV0
L2lucHV0MgpEZXogMTQgMjA6MTE6NDYgdGhpbmtwYWQga2VybmVsOiBQTTogc3VzcGVuZCBl
bnRyeSAoczJpZGxlKQpEZXogMTQgMjA6Mjk6MzggdGhpbmtwYWQga2VybmVsOiBQTTogc3Vz
cGVuZCBleGl0CkRleiAxNCAyMDoyOTozOSB0aGlua3BhZCBrZXJuZWw6IHBzbW91c2Ugc2Vy
aW8xOiBGYWlsZWQgdG8gZW5hYmxlIG1vdXNlIG9uIGlzYTAwNjAvc2VyaW8xCkRleiAxNCAy
MDo0NDo1NCB0aGlua3BhZCBrZXJuZWw6IFBNOiBzdXNwZW5kIGVudHJ5IChzMmlkbGUpCkRl
eiAxNCAyMTowMTowNSB0aGlua3BhZCBrZXJuZWw6IFBNOiBzdXNwZW5kIGV4aXQKRGV6IDE0
IDIxOjAxOjI1IHRoaW5rcGFkIGtlcm5lbDogcHNtb3VzZSBzZXJpbzE6IFRyYWNrUG9pbnQg
YXQgaXNhMDA2MC9zZXJpbzEvaW5wdXQwIGxvc3Qgc3luY2hyb25pemF0aW9uLCB0aHJvd2lu
ZyAyIGJ5dGVzIGF3YXkuCkRleiAxNCAyMTowMToyNyB0aGlua3BhZCBrZXJuZWw6IHBzbW91
c2Ugc2VyaW8xOiBUcmFja1BvaW50IGF0IGlzYTAwNjAvc2VyaW8xL2lucHV0MCBsb3N0IHN5
bmNocm9uaXphdGlvbiwgdGhyb3dpbmcgMiBieXRlcyBhd2F5LgpEZXogMTQgMjE6MDE6MzEg
dGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogVHJhY2tQb2ludCBhdCBpc2EwMDYw
L3NlcmlvMS9pbnB1dDAgbG9zdCBzeW5jaHJvbml6YXRpb24sIHRocm93aW5nIDIgYnl0ZXMg
YXdheS4KRGV6IDE0IDIxOjAxOjMzIHRoaW5rcGFkIGtlcm5lbDogcHNtb3VzZSBzZXJpbzE6
IFRyYWNrUG9pbnQgYXQgaXNhMDA2MC9zZXJpbzEvaW5wdXQwIGxvc3Qgc3luY2hyb25pemF0
aW9uLCB0aHJvd2luZyAyIGJ5dGVzIGF3YXkuCkRleiAxNCAyMTowMTozNCB0aGlua3BhZCBr
ZXJuZWw6IHBzbW91c2Ugc2VyaW8xOiBUcmFja1BvaW50IGF0IGlzYTAwNjAvc2VyaW8xL2lu
cHV0MCBsb3N0IHN5bmNocm9uaXphdGlvbiwgdGhyb3dpbmcgMiBieXRlcyBhd2F5LgpEZXog
MTQgMjE6MDE6MzQgdGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogcmVzeW5jIGZh
aWxlZCwgaXNzdWluZyByZWNvbm5lY3QgcmVxdWVzdApEZXogMTQgMjE6MDE6MzYgdGhpbmtw
YWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogVHJhY2tQb2ludCBhdCBpc2EwMDYwL3Nlcmlv
MS9pbnB1dDAgbG9zdCBzeW5jaHJvbml6YXRpb24sIHRocm93aW5nIDIgYnl0ZXMgYXdheS4K
RGV6IDE0IDIxOjAxOjM5IHRoaW5rcGFkIGtlcm5lbDogcHNtb3VzZSBzZXJpbzE6IFRyYWNr
UG9pbnQgYXQgaXNhMDA2MC9zZXJpbzEvaW5wdXQwIGxvc3Qgc3luY2hyb25pemF0aW9uLCB0
aHJvd2luZyAyIGJ5dGVzIGF3YXkuCkRleiAxNCAyMTowMTo0MyB0aGlua3BhZCBrZXJuZWw6
IHBzbW91c2Ugc2VyaW8xOiBUcmFja1BvaW50IGF0IGlzYTAwNjAvc2VyaW8xL2lucHV0MCBs
b3N0IHN5bmNocm9uaXphdGlvbiwgdGhyb3dpbmcgMiBieXRlcyBhd2F5LgpEZXogMTQgMjE6
MDE6NDMgdGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogcmVzeW5jIGZhaWxlZCwg
aXNzdWluZyByZWNvbm5lY3QgcmVxdWVzdApEZXogMTQgMjE6MDI6MjIgdGhpbmtwYWQga2Vy
bmVsOiBwc21vdXNlIHNlcmlvMTogVHJhY2tQb2ludCBhdCBpc2EwMDYwL3NlcmlvMS9pbnB1
dDAgbG9zdCBzeW5jaHJvbml6YXRpb24sIHRocm93aW5nIDIgYnl0ZXMgYXdheS4KRGV6IDE0
IDIxOjAyOjIyIHRoaW5rcGFkIGtlcm5lbDogcHNtb3VzZSBzZXJpbzE6IHJlc3luYyBmYWls
ZWQsIGlzc3VpbmcgcmVjb25uZWN0IHJlcXVlc3QKRGV6IDE0IDIxOjAyOjI1IHRoaW5rcGFk
IGtlcm5lbDogcHNtb3VzZSBzZXJpbzE6IFRyYWNrUG9pbnQgYXQgaXNhMDA2MC9zZXJpbzEv
aW5wdXQwIGxvc3Qgc3luY2hyb25pemF0aW9uLCB0aHJvd2luZyAyIGJ5dGVzIGF3YXkuCkRl
eiAxNCAyMTowMjoyNiB0aGlua3BhZCBrZXJuZWw6IHBzbW91c2Ugc2VyaW8xOiBUcmFja1Bv
aW50IGF0IGlzYTAwNjAvc2VyaW8xL2lucHV0MCBsb3N0IHN5bmNocm9uaXphdGlvbiwgdGhy
b3dpbmcgMiBieXRlcyBhd2F5LgpEZXogMTQgMjE6MDI6MjYgdGhpbmtwYWQga2VybmVsOiBw
c21vdXNlIHNlcmlvMTogcmVzeW5jIGZhaWxlZCwgaXNzdWluZyByZWNvbm5lY3QgcmVxdWVz
dApEZXogMTQgMjE6MDI6MzYgdGhpbmtwYWQga2VybmVsOiBwc21vdXNlIHNlcmlvMTogVHJh
Y2tQb2ludCBhdCBpc2EwMDYwL3NlcmlvMS9pbnB1dDAgbG9zdCBzeW5jaHJvbml6YXRpb24s
IHRocm93aW5nIDIgYnl0ZXMgYXdheS4KRGV6IDE0IDIxOjAyOjM4IHRoaW5rcGFkIGtlcm5l
bDogcHNtb3VzZSBzZXJpbzE6IFRyYWNrUG9pbnQgYXQgaXNhMDA2MC9zZXJpbzEvaW5wdXQw
IGxvc3Qgc3luY2hyb25pemF0aW9uLCB0aHJvd2luZyAyIGJ5dGVzIGF3YXkuCkRleiAxNCAy
MTowMjo0MCB0aGlua3BhZCBrZXJuZWw6IFBNOiBzdXNwZW5kIGVudHJ5IChzMmlkbGUpCkRl
eiAxNCAyMTowMjo0NiB0aGlua3BhZCBrZXJuZWw6IFBNOiBzdXNwZW5kIGV4aXQKRGV6IDE0
IDIxOjQxOjE1IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZW50cnkgKHMyaWRsZSkK
RGV6IDE0IDIyOjI1OjA4IHRoaW5rcGFkIGtlcm5lbDogUE06IHN1c3BlbmQgZXhpdApEZXog
MTQgMjI6MzM6MDIgdGhpbmtwYWQga2VybmVsOiBQTTogc3VzcGVuZCBlbnRyeSAoczJpZGxl
KQpEZXogMTQgMjI6NDg6MzYgdGhpbmtwYWQga2VybmVsOiBQTTogc3VzcGVuZCBleGl0Cg==


--------------cU42GeoFRysy013oKy3ywltK--
