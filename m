Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBE6606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWH/pdzM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xacBx-0006Xq-HP; Mon, 07 Dec 2026 12:07:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <akshatrawat095@gmail.com>)
 id 1xacBr-0006XJ-7N
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 12:07:51 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <akshatrawat095@gmail.com>)
 id 1xacBp-0003L4-Lm
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 12:07:50 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-386d1859e1cso46352eec.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 09:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663268; x=1797268068; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gRhI4YjrxBbmPlD249emPXj9AR4OBiuJDQ0iSVVT+Bw=;
 b=uWH/pdzM3BkRN1SJ0SvFCJUP6IadU/+SpCaf6fL9I7fzZ/pH31ipVjus47amB2i2jE
 5+9zlunQmnzpiby9mtJljMMsUg+Fn9J9tbbRy3NLEFK9LI4si2tgOo68dnuCwtUTm40M
 MeymWICYgukP3tT2mUGBeDMuaoqQbEMIJOpTk6i6xmJRlqFOzx3ybnHsdyHPFLTtcVAg
 9baUh1UupKmC1buHQa/rYNR8a64CB/3YvnErl83PVBa/UsKq2GzfP1pEChMZCFHQP4N/
 pdxEehinQzFJFHDpFOjaDKHSK9+PKbBHRCAEHMTOC57TCC/YXDwJIr+aA2PBlZ7F+Us6
 6ATg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663268; x=1797268068;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gRhI4YjrxBbmPlD249emPXj9AR4OBiuJDQ0iSVVT+Bw=;
 b=d0VPxmpkI9sTFAW/51w5V4JZl3tMQn8WZRpFms3whnYMQIfBQaD+34v7RnMsI7hAmC
 9cY+4isryufNypGXuMroibQMvyYK/5YscuIG9uJgWAt+mMMY0cKwKIKZSQJ21zoQutAh
 sTQUvp3WH8DSEoq5CQcA6PNoFt4cUvhut/QJexz2oxOtVC5d8/AUE1auJ6VCXVaETeKc
 G8Bpangt18zg6wVXD9aHIZT/N8tB5zTYVoDX3bYWp6wsx46vTHAENzaJw8abzA+c+duS
 FKHgV2e4eIcVB4AC5rG90h7DmSX75WXv9D/MOybwqHh6o1LknF5gTJ8aPzHFMPKeU61n
 YDng==
X-Gm-Message-State: AB4q+uHycXgbPnHOsmKFpIq3V55J6WfxKTMooic88PtfA68STVnOSeh3
 RkQJj56ccAUFxaFDURp/8J6c6G2uVLruCF0fzp/obsP2KsQlZeDqFX8x
X-Gm-Gg: AZFdTZd8bv8XQQt7OuvwmQAdpxd0rUYBJznumfBs7TBy9ydpwHsP2eWOGlYL0ehHZQN
 c+HMc+F18BNkW3YvE5/XcuDuREL+W7q/E9OLYjNq1HDwDjaTz7lG80l9QR5GdqQdzSt2UYUWG0z
 dmZY2fPh/04gDGS0EVFMdLoQKQgi4tr2C1sJI5fa0jtoCfwBJSvxnmO0S3Nh+AjEOR4D8G2ruWr
 /EwieqqIao9qEvtYeIMrbBcryGq1z776g1X/Z4tUEosQY8tfRpucSCfiDSBpVnum9haux31KPXy
 VqfGN+HIJsP6gU/IpHkEsuNop6NAs2E9dioVGAx/KR/qYwDQTLdqed+MpWQHzDpLuXCprrGftbF
 tUy0BzSGFayxkf3DsVip2hhlv2PiK9QIu8q+NeuZlOr+tibZoanLD2IAFFIbdRWLdZNHuaSbXCM
 yGDoK9ljeSPOQ/ZXHaRSai/F9Xw/NJ3eozwZwmQ4w4jZ/8H1507M2KweLm/VknanXf4jtDZ4JFV
 5SC0/Wpj3N2eopGl7G3VR4MfHW7rssRf6Xc3i+3UOnKHk2BKVB+IueGNsUrC1kocHermAs54n0E
 VSAFZVOb3fjCLRGxxQA0BHzPhwqE4WX5//3f/P17i3tqc/UioEiNQeK2fAED
X-Received: by 2002:a05:7300:f3cd:b0:389:9ebd:5538 with SMTP id
 5a478bee46e88-389abb37be9mr152094eec.0.1796663266443; 
 Mon, 07 Dec 2026 09:07:46 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.58.56.113])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875226fa94sm40983011eec.29.2026.12.07.09.07.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:07:45 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: Eric Blake <eblake@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org, kwolf@redhat.com,
 hreitz@redhat.com, stefanha@redhat.com, fam@euphon.net,
 qemu-stable@nongnu.org
Subject: Re: [PATCH for-11.2? 0/3] block: fix FUA flush ordering with write_gen
Date: Mon,  7 Dec 2026 17:09:30 +0000
Message-ID: <20261207170930.439-1-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axbJ7nX3QA6Q4wz7@redhat.com>
References: <20261205092514.404-1-akshatrawat095@gmail.com>
 <axbJ7nX3QA6Q4wz7@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=akshatrawat095@gmail.com; helo=mail-dy1-x1335.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:54:53AM -0600, Eric Blake wrote:
> How long has this been broken? We are really late in the 11.2 release
> cycle; is fixing this something important enough to hold up the
> release, or is this series better used as an early 12.0 patch plus
> later backporting to 11.2.1 stable? Adding qemu-stable in cc.

Hi Eric,

For file-posix with aio=threads, this goes back to commit d402da1360c2
("file-posix: Fix aio=threads performance regression after enablign
FUA") in 10.1, which switched raw_co_prw() back to bdrv_co_flush()
before write_gen gets bumped. And the generic block/io.c FUA emulation
ordering issue is even older than that.

So it's definitely not a new 11.2 regression. Better to land it early
in 12.0 and backport to 11.2.1 rather than holding up 11.2 this late.

Thanks,
Akshat

