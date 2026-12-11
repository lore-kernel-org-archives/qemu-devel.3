Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54AD606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEvDCX5f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbvkn-0003QY-Dg; Fri, 11 Dec 2026 03:13:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbvkk-0003QK-PD
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 03:13:18 -0500
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbvki-0003Xh-J9
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 03:13:18 -0500
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c559cc3d4a9so104937466b.3
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:13:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796976794; cv=none;
 d=google.com; s=arc-20260327;
 b=ZxLju5zLTnFO88EpRkeO81BWAo+GwAwWbL1IHVR0cwQQz9Ci1mq3Y+edobBNRxoNZh
 SWMwB6rGVd19gG3MFB36rQt7Wspvd/jOGCHy5K1WGhXmrCeGKnU3UcuFeIDCeNUQQGVB
 EqeqKXo9aEZCzWgGwRM8Y/eQ5V12YV/J9z/+naM3UN+g1iersfHNZ6YxblMaqdpSydUK
 GkJvoXcP4kJXRnT3OiOo/cS3rctJLhFwLu1Axc+FRNgXD/NTdHeP5F5IwsvSCN4JkxK1
 Dpio0LhLKZGmQc80jCTQSSivwMcVKmJeIaBuU25sFDjk+8NTmIN2ZOKem5p01yDkwRet
 IyeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=3zC1PwbpyfysGKSO/P+ZFOD8o0RZkBnlmq8gTNJxP9U=;
 fh=J4eSxTw5fnrvXKRhMLpDtr6WPmQv7tus9MfushwQV0w=;
 b=ZOmjjKmMMgU1MP+l3K+Zbvq3Mb7UfRe6ZvZ27f1p7l3/FPK10O9lVALoSELzBUIEbH
 JFK2zWDEF5e3XC9TieCn6qlZjKVJZVLi8TMYGlnPX6gxaG3vpKCLXqDyZWwGO6uneLIB
 pYPLpieH8Xgl9F2ukfyAQI39nDPA4LRQMx7jhvtJHEcrV0KK0immE/yp4+LsvVuzpCv1
 jTSGUvrUpRXAzi8JgUX8wQBNeu8Qb21joeMRcF8ooVxHW9XurXh7jb3w4owiP6/XaW+U
 MXnQNlc1ykEM6wSkkEtIs98eCxw4ixe5TpCpEDVmZ9cDtWsufU/R4k2FDMSlJA5eHLSA
 tHaA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796976794; x=1797581594; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3zC1PwbpyfysGKSO/P+ZFOD8o0RZkBnlmq8gTNJxP9U=;
 b=rEvDCX5fWWRsKnqF5bNLnE1NYKrVCJnqcOkQdWIpZ9J/xXrfhdL4+W4wi5ktmnHsrp
 vw9tP5DpFNXrQcJwywmd+LN+H5RfVFvDi6CPx0mXjfnmmCRR+XX3VOEOggW+2a67N3q0
 x/cl17eE8zoFK25gZkR5RKNSjJzDcjCWTWXl68kFe3u1hyxizxZrigTPB8oJVQG6UlI5
 t/Qh/23C8YpjFTl0QdczfyWEfEiFnbtApXueqdWX2VSrEK2wFqHMbHe1NwQpXYQxtkOQ
 KjZXSvm5AjA4e7wz4Hhg/7qciOOxiOR6My6j4WVI+ZpWAEvkzW1Q4ccLghk43FyijALJ
 g+qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796976794; x=1797581594;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3zC1PwbpyfysGKSO/P+ZFOD8o0RZkBnlmq8gTNJxP9U=;
 b=uk8pJgGq3clUpjj2Oh8mIvwkkjpfGsy1luRuYEA9JDwl32/Jfm/HEQ2KLIVPpM+81M
 NbhYlo8S8TdCL/nReS3GPVXa/rbCv9hNXbhTVPTdMIrAioVJC62BDcJ3g1q2zz/+cwl8
 SNG4HNufEOnRIQbt0bAEXxRiU1qpqKBT4omjUtcpF7qhBCSxrhYVZCwqQRaiyOjPnoJB
 /BSNyudC2AI8DRewXJkLRofA6P7NfMZ55ACjbOX2z7Ez4nS0ICw3OoTo11pa2ha6v7m9
 lI5+rLtlUqrKz6Dw9zdOaEJ/tLuRkxuIga/Wy8e3JGicHCAGX1WHq63iBKPlwc/a172F
 mpsg==
X-Gm-Message-State: AB4q+uECDuJ9NVWnVfnggHGj7mOkLIpnoPsV6/PX+dbuCAjrA0Xv8/YX
 WIzh4SWz9RwCaLQosn1UTiH3+UnejHLEiGbEGkbBzSRbqOgwzJF4nlffe2eZ/nxPXsHyKdMUWro
 FVeraipsGG5XNnM+8ClLXPbU7CgapZ29/Df8zstxa+7LA
X-Gm-Gg: AZFdTZfOH//NVOSPIOfLQUgs8gviV1Q1ToFkbCXzX1dLqhMaA8CVWnxh1zn6VhSgKCK
 aRHK1nN4matkdNlg9dMMhPW3W+mm/S6QGygqzkaLTWtBheOZo4oM5OJyp+EOnMufUqtBcIdytDi
 NLNEYi/tQVrURVCsR1ttrnXqnLK7bCT8XZhnLvHPJRbQUa34xjrDuSiuXRIv6QWYZTnlovBPw13
 l4+7bySqbaH31B5VL1qWhgzx7rTKWEKcWeH5+HUQK1PYzC7tvAdL7RfvplwLFc1pCYMNFPUXD/K
 92zEKLEMIStxT+FQCH56JGIPKJGBbsY6g8bm3Kqw6v6+Vm6kagkXm/qSkgJ2y1N5an3lJqAINRF
 X2RceHs+ZOCh22GrqmhRFbT6bKx+a5KVQYO1qxFu5BfwO/m39dYtonPNna1+cCWr7criq/JHPJY
 aKBgUMJ163eFwh31uGEoXjc8dlCj60ztw=
X-Received: by 2002:a17:907:9282:b0:c49:9231:5518 with SMTP id
 a640c23a62f3a-c55d11669camr117357866b.21.1796976793664; Fri, 11 Dec 2026
 00:13:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211065707.472451-1-alex@alexrp.com>
In-Reply-To: <20261211065707.472451-1-alex@alexrp.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 02:13:01 -0600
X-Gm-Features: Aa3M54omsFExoTM5h0-Dz95_pkFLgiJuFhvEIUBwwPxYe0lsK38FIAOipKPoowc
Message-ID: <CAHDi9trPF=Pqoj1rEEd0AnmCeLt2gE3CVYTtKp3D6m3goUGvyA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] linux-user/mmap: fix a few MAP_SHARED_VALIDATE +
 mismatched page size bugs
To: =?UTF-8?Q?Alex_R=C3=B8nne_Petersen?= <alex@alexrp.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62a.google.com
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I audited the MAP_TYPE and MAP_ANONYMOUS handling across linux-user/mmap.c
and syscall.c, built sparc64-linux-user on an x86_64 host, run the unit
test suite (115/115 passed), and verified extended file mappings with
MAP_SHARED_VALIDATE under qemu-sparc64.

Reviewed-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
Tested-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>

El vie, 11 dic 2026 a la(s) 12:58=E2=80=AFa.m., Alex R=C3=B8nne Petersen
(alex@alexrp.com) escribi=C3=B3:
>
> This fixes a few bugs related to file mappings using MAP_SHARED_VALIDATE
> when guest page size differs from host page size. We encountered this
> problem for sparc64-linux in Zig's x86_64-linux CI.
>
> Changes in v2:
> - Use MAP_PRIVATE for anonymous stand-in mappings instead of merely
>   turning MAP_SHARED_VALIDATE into MAP_SHARED.
>
> v1: https://lore.kernel.org/qemu-devel/20261208162237.307061-1-alex@alexr=
p.com/
>
> Alex R=C3=B8nne Petersen (2):
>   linux-user/mmap: reject writable MAP_SHARED_VALIDATE fragments
>   linux-user/mmap: fix MAP_SHARED_VALIDATE for guest page size !=3D host
>     page size
>
>  linux-user/mmap.c | 25 ++++++++++++++++++++-----
>  1 file changed, 20 insertions(+), 5 deletions(-)
>
> --
> 2.53.0
>
>

