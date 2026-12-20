Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E901606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpVslObN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfI6d-0003IN-VM; Sun, 20 Dec 2026 09:41:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <isyanfei.xu@gmail.com>)
 id 1xfI6b-0003Hp-2T
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 09:41:45 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <isyanfei.xu@gmail.com>)
 id 1xfI6Z-0001fA-KM
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 09:41:44 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8e0bcaeed37so2325235b3a.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 06:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797777702; x=1798382502; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qLSwaBT4jCbRHQHrR0dvF0kRxPpZy0/kdlyGOrdmmwY=;
 b=vpVslObNPaw5AakSzOH3IWehaTas8b83O44trAY33VplqSihT7J8h0v6Op+fkJoXIw
 sucxE7pX2rcds1/TfsH+iC4/flwqpr8PNxighCZSRtcLeOErb2/pe70BcLWFZCAAgPUS
 qRjoTYfuzj5MEmaU1My7c3ZPDZEsq/BUVaUfk8/rWobe0RmLKTivr/sBkxdZY4BmYJ1q
 T7Vffna/uYlPV1XF4lkW9WTpYrzK91q9Yo0Gxfcka2sOhTDD649aBYmgbtdya7Pp2BUB
 R3l8FMyylVJIqRZSs+sdbh8/QoQxc/LI+8dWIkbxJ0FHBkaDgcP//ro/yzg/68t4Pd9H
 atNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797777702; x=1798382502;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qLSwaBT4jCbRHQHrR0dvF0kRxPpZy0/kdlyGOrdmmwY=;
 b=VhZtK+kLFK9cyYNcblQybM706i24hz1b+MjYmPakNA1wCpcw0lYYZTSev2GzfjFsGs
 +vbXXrEDyJFrYEzALHgTE4hQ5H/OWon+vYLMATWqr4/7w51uoQmZUSAP9NvNCeizoW6i
 KhGo68leUunO+x7xceZ988pa4fSpuGDph6nEO/XdtzLk5ZsdEsXGc6r/VM19F37V5ozx
 zYYCAbsCVhNOBX5oGruo4FNNJKnJKwNN4QwXWy/j8qmTR1rdnyxFpYLVcyb8k7E1wTwm
 dfcPTqL0hHSo68WgytnfRGToMMQrrRMVrZD1TxRORi6282f4hEP255ToVbEr1FTG+0RX
 6hAA==
X-Forwarded-Encrypted: i=1;
 AL+hErFKQC1sEv4e/TAe/jSgQdNBvECBNSRRgQgJ2PIovw+fQbYBKPObxfL8G2u2ChfzOBqAqCCzl1AVAacD@nongnu.org
X-Gm-Message-State: AB4q+uESm7nvxN6/bTDXGW1yk38MHzG15nUn8VERlYF2PQJJf/8urWJ1
 AEcUqpmVoVi+sZYQ+wvjcObmNlNkP7JRir7epAtrtotvBevPYfBjxNcj
X-Gm-Gg: AZFdTZdecBYMno2r8Imdba74IiePTADfGy2CJRAD5u5hXNSOWB/2QHhYfB3lsNFQzx1
 MWuRi51saLzAKYdRl1vCQua3oZUOY5bdidfUNNtwIXj6mjvFYOdN34c69Y51UAiBKSV5HW7SyMT
 R+cgwFWBsxsVij4cdrd5rYvc1OFdrqRm6EygV+zXotzFUs2AiscuhHvbMrj1wGFhanWy99bztR8
 po3WwUttVI64ceKSOcdlOxLnKHiEi9lUVjsI1bJkxM37adKSKhGdOybwxcOwg6jsAh+smPUZD08
 xal5lHcH7wE6/kglDusI23jOJTaNuaPLdUaGzOZtzua9p0xCNFpbMiXMeRz2WCN/3Votlb9qh4H
 I0AWap+XbyLJ95Ozm7xMd7gOlsaaKlGu4KrMpVkWKDQ/TCAwNmOIhcA6+t3gKWNH97mX57lq7ki
 C5LqidPWrJBqCFbzeJoNgFko8p1x4A0uEiUEJYb+X+QGVLuwfEMXuSQ5aU1fXaHQzFOZWADxbER
 eWgyAQHoZScN0l4mdfbwIasU/hq06L2mgjRAMWOD/oUqZ9XUMoNNs+Z4gJo3z/GhD+eu+WkJGV4
 Udv0CDGsHCLr3rdp67Y7fa4AhelmpB1IUd3YPvjV1F5I7nylEBCwFQLQFGdFDPl8OGqaDw==
X-Received: by 2002:a17:90b:4fcd:b0:3b3:af45:6a6b with SMTP id
 98e67ed59e1d1-3b9b388f54dmr3487099a91.3.1797777701574; 
 Sun, 20 Dec 2026 06:41:41 -0800 (PST)
Received: from [10.254.230.27] ([139.177.225.238])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a691f610sm8084614a91.0.2026.12.20.06.41.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 20 Dec 2026 06:41:41 -0800 (PST)
Message-ID: <b75c0049-1f4c-426b-b72b-721f331bb167@gmail.com>
Date: Sun, 20 Dec 2026 22:41:31 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] migration/multifd: Unblock receive synchronization on
 thread exit
To: Fabiano Rosas <farosas@suse.de>, Yanfei Xu <yanfei.xu@bytedance.com>,
 qemu-devel@nongnu.org
Cc: peterx@redhat.com, qemu-stable@nongnu.org
References: <20261217112024.1989663-1-yanfei.xu@bytedance.com>
 <87y09mtksu.fsf@suse.de>
From: Yanfei Xu <isyanfei.xu@gmail.com>
In-Reply-To: <87y09mtksu.fsf@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=isyanfei.xu@gmail.com; helo=mail-pf1-x433.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026/12/19 04:07, Fabiano Rosas wrote:
>> During migration cancellation, a receive thread can exit on EOF before
>> reaching SYNC. Without its notification, the destination can remain
>> blocked in multifd_recv_sync_main() indefinitely.
>>
> I don't see it. Could you clarify which window is this? Why is the
> incoming side cleanup not kicking the main thread?

Ah, I made a mistake here :-/ After rechecking the implementation,
I confirmed that the upstream cancellation path doesn't have this
race window. It exists only in our downstream QEMU.
In upstream QEMU, a similar hang can occur if the destination has
received the main-channel FLUSH/EOS marker, but a multifd receive
thread encounters an I/O error before posting its SYNC notification.

Regards,
Yanfei


