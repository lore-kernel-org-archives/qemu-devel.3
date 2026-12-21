Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A57606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 06:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D15efJyu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfWou-0008SN-1H; Mon, 21 Dec 2026 01:24:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kmehltretter@gmail.com>)
 id 1xfWog-0008Ri-F8
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 01:24:14 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kmehltretter@gmail.com>)
 id 1xfWoe-0002qo-RT
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 01:24:14 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4ef905a6745so625725f8f.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 22:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797834250; x=1798439050; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cfDJ8k+3faFlbn3I/AxOo+WUw+EYmbvDQCfscfpBKAA=;
 b=D15efJyugnCCnhmYCVrveJJ4sjh7a8u87FAfpPwX/ioSuhaLJVfLprMJ91B+i1RcPM
 SVtq/PVtjNod3Wkl1mmn+7MDKM2va2zZOLkNfN2rfaHLyszgpGzvEPxJQsBzwN93VbjP
 vZKYUN2jMgv21BSsXcmDaOPDL02Zp0kkHjaGgwQWOUTTurZVxSwRgMZ+h4KVQ6AUfeFE
 oSLd7hlmZlVwxr77CED+JAQwVtAuxWwtupr1FReUm1IvIbVS4fi9L6cPh60/pJZREtxr
 y+JL9i6cQE8Vyqxi+mEPpeTL54YQirmGoKx+QfD8nW9PIp5szvLklEAgD9g/5ToysZrV
 voLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797834250; x=1798439050;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cfDJ8k+3faFlbn3I/AxOo+WUw+EYmbvDQCfscfpBKAA=;
 b=gMEVvhbRJyiYrAnba+/TpLe8eswRpRyAURQQq4dfYaxbGG8TJiDXju+Fn4llh6aPcQ
 uTIYbBW6TnwFO+gaYkslBOYbdwgCteTvdBxtH6rGB9Y9GsH6Fk5cFNTQJ1gtIoFbKAy+
 kGSUYW4nHmLdEJ6zUHhbqaCxlqLeK0YATHvaIiha9mMxVu3hEqzUKsXeyYo5ka1UEdDf
 eTcIp39UozBgsQPUdH0Zh9hwh5DlHOb8uVK7DLyXYX9eYgcKKwboUMuYk1q7yxe019tr
 trPWXQCrnjf7FOeu4OJGsFkGCNGXFb/ZXZo9VLzLAEQbA3vXkMVpU4xUxrbkphiHCxQE
 E28A==
X-Forwarded-Encrypted: i=1;
 AL+hErHCRQzwHNd50/lufPxpBqG+rhbiLpcK2NoJlFiDP4sAgf2gPwhH9dnh49e9KvznytGUcwvjUcVWOf4C@nongnu.org
X-Gm-Message-State: AB4q+uE+44PUnBeDPlPbyWJEAMapYIsO8bfiFmm0eBisW95JvxIAdEyB
 65hc6PJUUgj3Jfy0ttbs7fL4jgh+DsK/2lrQy4u1gK6zUg6B6+Z0I9qC
X-Gm-Gg: AZFdTZeuM79hHb22+kbuJEjGRaO2YHLecfQQmQ9cqfLB4FHg8Z8HFFYu33dx18PZ8/6
 MtzbgDqKWa5OFxFNetEG5rofPu602EV4eGvx08vBazYMwCkjGBnitR5llXXzy9zs358ppzBZlLz
 pBmHfrEob3lg1mq2IZb+qkZmeAvJYR/L+Y6zeOdjARWPFByo4lD4/APF6/wnNXLSYPZNiLld0ZM
 z2wlw9uDG6i4PsvbWeXtR25toOXz7jzTpIhtpYDhFPVbJ2cfTvBEpbnOM4D5pU5NxYLoy5fzVmL
 dcGlr2YHypRHgGDfojE5m3Uu56fJWqw04ND+XtgLrV/tVs4oPZOlC65pFNCnlnPd4JyCq6CpK3E
 rFfWPnAmvwAUy0DdudtMU33YOx/LZ4NKogfv+9sBWd/ukcZh7K3fGZMNUvekfFGvf5mwn+Hs+5Y
 +Rait93gEn8Q5jYTAswWet0gz7s01F4JqZFxbh32gC6wcpxLL4m2b633+/tiMMXb9dkjDBk9Nrk
 2I+3UaV9GwNo8JRHRT7wMyLqHIL8IUHu373SKbDCbgOI3pW4aeccgY1QoykYROGZInZzvJRBdJS
 7WqV3Z2W56rkLLfztfICZgaf9+adeadmmiK0jWe0YAxAxyzvxDxT9LhlZAwg2Ospao5bJU4Cbas
 Sjk2Qsq6B0TJN/e74IU8rI+XpzaNXxGykKEq+26Ycs/BJR1CN0uCJaEPDkmr6o+/+VM/pkyLxt3
 blnm7NM2BFGevrqguqtUSy7CJQ3Q1ljAYHPrsLVy10sFdmJ8OutH43OybopYc=
X-Received: by 2002:a5d:5f84:0:b0:4ef:21d8:f24b with SMTP id
 ffacd0b85a97d-4ef21d8f439mr9494272f8f.3.1797834249641; 
 Sun, 20 Dec 2026 22:24:09 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a02-3100-a196-cc01-d1a3-8e97-628f-8520.310.pool.telefonica.de.
 [2a02:3100:a196:cc01:d1a3:8e97:628f:8520])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm16074607f8f.26.2026.12.20.22.24.07
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 20 Dec 2026 22:24:09 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-ppc@nongnu.org,
 qemu-devel@nongnu.org
Subject: Re: [PATCH v1] hw/intc/spapr_xive: Reject TIMA accesses without a vCPU
Date: Mon, 21 Dec 2026 07:24:01 +0100
Message-Id: <20261221062401.17902-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261221045422.2688-1-nnmlinux@linux.ibm.com>
References: <20261221045422.2688-1-nnmlinux@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=kmehltretter@gmail.com; helo=mail-wr1-x435.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:24:22AM +0530, Narayana Murty N wrote:
> Add a MemoryRegionOps.valid.accepts callback to reject accesses
> without a vCPU before reaching the TIMA handlers, while leaving
> normal vCPU accesses unchanged.

Tested with the #5021 qtest reproducer on QEMU master e3245deb0de0
with UBSan. The read now returns OK 0x00000000, with no UBSan error.
QEMU stays up until the timeout.

Reported-by: Karl Mehltretter <kmehltretter@gmail.com>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>

Thanks,
Karl

