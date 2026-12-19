Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07681606A32D
	for <qemu-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0li1oMhf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xenAD-0006fV-Ad; Sat, 19 Dec 2026 00:39:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xenAB-0006f9-5e
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 00:39:23 -0500
Received: from mail-dy2-x02.google.com ([2607:f8b0:4864:36::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xenA9-0006X0-GX
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 00:39:22 -0500
Received: by mail-dy2-x02.google.com with SMTP id
 5a478bee46e88-33e5ae86ff2so498922eec.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 21:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797658760; x=1798263560; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UbIfgSRCMILAVjrt6t1zFhfkeDBlkggGbD1QVyaRAzs=;
 b=0li1oMhfUWcV5IVRGn1nJOy4I/JeBWeJ8rTKAPmnDnTlfqIezPGBBPP4V2ABHZSSIC
 DeYNwrqH5vZHC5FNYwOHolfTZ2OwvUuV2LIeNf8yti5yeMQC4eJoHeltl5fzniEDjmBH
 EwlUZgRFszA/CI1Z+soAW/zOFbsqbnIJzwffQjJIdC2NiUf6jHE0vZW+BkIfZX3Gonw6
 1hupE38ppdsznTenRRjNt+ExGGjgJUwGlQHG5HUG93FWa5pzgxj7WHa+E8YeEwwWcw/l
 MMKj0NgdKyWHfRsDtBrYGenkp8fZt5R7y5EajG2p1AbKYfgO0lSNOgHTvXwLxI6YV4so
 ehvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797658760; x=1798263560;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UbIfgSRCMILAVjrt6t1zFhfkeDBlkggGbD1QVyaRAzs=;
 b=cMzvjCryEUf8NA35iDqo5RVYYCgOYyEsGpwWexI3DhEu64NxoXxrb3MUKW+0M1VGvv
 XKHpzLf8PnnRYj4UxitZLVhm7XIDVvjdn+8htUgKwcyHcGR+gXuPYtc2skflNne3flsV
 vtfmOPXVA6vkBs5W4B3/dElMUpMOVbjzOX3JAQH3v/DtPdmdpQZsJAehX5D+ZSqynY86
 ud1xybLR6EYr0MW5fQScseyn4uoa9OR3WdfJmkPRDvghJRncuVyQIOV9pLJhCfgm5ah1
 rz7P+uwLxt/xb0MJQ5CP8e9JspsN0xhCOdD6P/vWSNj0QZI3byZpaZdAnOffKAqfYpu9
 tIIA==
X-Forwarded-Encrypted: i=1;
 AL+hErF7AAM0+M8YD1DpkcoOor6pic7O5p8beEzJ7VsNnvmncTyODxiGdR+GgzLPXCTr9PzZcbtCEHW1Vyj0@nongnu.org
X-Gm-Message-State: AB4q+uH5CpyA3Srok914XDnE51ZGMrcp7HVreJH93t7PLYP2wNofnVJw
 hlZxAJwwQ62Rc/o8Dmxe+CsEk5yOHAeYtnlaNN4wCRSp52+DPe5fHeLJ
X-Gm-Gg: AZFdTZdGpO8C4NxEiVAernF4NhZcTwqEri0dTeHA23Entk13aC+UETrnJttkQuGgTK1
 GrzZm3IYEPerrxrUK3Q2PuvF2oOrqIFXfgB1dlpEHq4nd03S9vLk0qKr7fsyCd3xYPulKip+/cg
 SLrUiQULMPmk7Mw8SEZJjTiwegIKbBlT2Zv5tdr+S8UFf8CU1gFkRir/KVhl35ngYvS09TqJyrm
 a10o8FB8hORHygqgNVBsN/MWz/YFYsV0ehT+Chb3OFmyuFMzR6HSoqSWSH0psTnW2WUuHBE5aIH
 3CYL0Z7aebsBZoJVN/KvvvQA28hHJ10SM9YUGerAdTJN/eJbybok49Q6BgfboLcuHhl1h2QLFlR
 kSRd/eclHkk+vyrkHHTDx7U7lwh+IRX61nKqP2+VDiVsITXBpGg1QNAZLjYgEJAioGyb04a/48d
 dGsswWeai4AXMW8hj2eNqkHJMWEM0V1VGerG3b6NTYIpPsOCX2liR6phJERL4DBa/O8dCLGvNHT
 BiZhncy9lZPCvZKON2zAzGoTTwkpP4sx27KuofbjftlAIjfIDZUR9nEXziWRkjYLTwVpgK/CHuW
 5ZxAs28BE4T0CnXEaJGueut83kD2Ys8tiAJEocAQDXYZTjgkqzPjKVHW/MpEwRjEMZ747FEmP6T
 n13N6mhobVUbpd0ywcxM4eQY=
X-Received: by 2002:a05:7300:1155:10b0:387:3dd4:e79 with SMTP id
 5a478bee46e88-38a9cfe677bmr536044eec.26.1797658759568; 
 Fri, 18 Dec 2026 21:39:19 -0800 (PST)
Received: from world ([108.181.4.107]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm2381335eec.22.2026.12.18.21.39.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 21:39:19 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: Zixin Wang <w1355457260@gmail.com>, qemu-devel@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Bin Meng <bmeng.cn@gmail.com>, qemu-block@nongnu.org,
 Chao Liu <chao.liu@processmission.com>
Subject: Re: [PATCH] hw/sd: sdhci: allow ADMA without SDMA capability
Date: Fri, 18 Dec 2026 21:39:08 -0800
Message-ID: <20261219053908.58150-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179765258413.2102512.15861663595813537041.b4-review@b4>
References: <20261218124949.382031-1-w1355457260@gmail.com>
 <179765258413.2102512.15861663595813537041.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:36::2;
 envelope-from=w1355457260@gmail.com; helo=mail-dy2-x02.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anirudh,

Thanks for testing this on real hardware.  I am working on the K3 IOMMU
part and was testing on our organization's downstream branch,
https://github.com/processmission/qemu, where I ran into the capareg
issue: 0x112834b4 (ADMA2 set, SDMA clear).  Since you read that register
on a real k3-pico-itx board and did not see this value, it looks like our
downstream implementation is wrong.  I will withdraw this patch.

Thanks for the test results and explanation.

Zixin

