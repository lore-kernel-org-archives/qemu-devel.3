Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BBF606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UEgzGNeU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=knNgWqQk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbNdL-0007yw-2m; Wed, 09 Dec 2026 14:47:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbNcu-0007wE-TU
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 14:46:57 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbNct-00089s-83
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 14:46:56 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9H9V6R3135496
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 19:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8m0UdKFZmUzqCV/qgf7LoKHLfEpQCeOmBZBGb/oCY+c=; b=UEgzGNeUTr66EQhx
 t/4IBFQffkfeIwi6TKaS4IUTsj64zJhb3ZuBtgIPBw4l40GmI4aturxIFeOT7OOW
 MJhOMAED7qWep7SvhIGigzXwST4JL8r7ixmewOgCcHZLFhJmq97CmfTBhQVkOmhE
 OBX1jUdZnpmKyk9WlhVO1ZJnSnjeQSvOBSAM/BHlxEecYmPSlhA2c8PMwhNuLTL0
 6LxYExV8fEYQpprRx5xqMPszvjCnEuY2j6dE04d2SKnrC45purfliOGzgE1sufnY
 fPmHHkumHY4i0Dp+Ak79GBZYLaVMBZC5fzJzWWCZ84c+dUjHTC1OPRefAN6yRT6f
 V1lrZw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb520rpb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 19:46:53 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-382af5cfc58so3537508eec.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 11:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796845612; x=1797450412; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8m0UdKFZmUzqCV/qgf7LoKHLfEpQCeOmBZBGb/oCY+c=;
 b=knNgWqQkSR11tw0rvKUh3iN0bzQ2+7zvyqxq+f/7K+Wj97SWtekvHKY+M8uL10lPo0
 0A8a2deSwIqJYbknIye1guFKnCuwuNDBETv+Mzjt1ghT/lYSvG9Ndb1+tOLcRifaAUSK
 bT1kSsg1P35XmMHOIXlPggGkNXXHWIBY86NtJVVzWrAPkA9P1HMrdo8eXDDpq6bPbD5P
 69JyiCrVxk5xVAyxdtqvTh4gCmxlL6WkUN5hDY9LvBwDrLjmmIUOJzQtGsVwZd9Yp3+8
 Ce47xlc0t/hyEo/LWVozt6cW3LidllqE/oRHJdwh1rmQixv45AKKSZ3zC1lXbRH841OH
 lFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796845612; x=1797450412;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8m0UdKFZmUzqCV/qgf7LoKHLfEpQCeOmBZBGb/oCY+c=;
 b=M4NLRnINxWikbDFTavTGys+YNhyeICIItPHEJxpHgvPIRVmCdrJSOeLrmkixPMKtPS
 Mao6N2KoGnKs4RFybh8cvoh4Q3xHPLEYMZaVEz+0TIh2dZ9TXR6yg4wD1A82VjCcfJm+
 Hvhi56mekcFHDHEM4V3FKcNUY3+hr877k0pSwdNcDvfCXBNoO9szoDXiGaeNNhU0kdqu
 DN8EkAxVIOdSJvAvSKPBc28XaVg9y3+3A7aWO/OxlqHXZ7rb7uwixu9nc0K3ONFpdVbO
 Wbows7fI4a2vitYGA2VYukcCfcw9sas4gw9LBAniqRmujNOoHOM1A2o8nz50CVDvI2od
 cpow==
X-Forwarded-Encrypted: i=1;
 AL+hErEIIdDVufZJ8+L3mcbHOIPq/FdKiAFtXQLPNZgUNnzdmPfHOhJE10FOQTmdqEn2pKWS9CLGsncniP+o@nongnu.org
X-Gm-Message-State: AB4q+uHCMaa6um+1zwl70mEs3tfZG2wVF9wxYlxqru3bB38xE0ULfFHV
 IdDQk4ksVLfaoYjEoAwYBy7niGn2s8P2fieFEDY7rBoWNYe2Fu69tD1S7UbVV7huX5DIXN6pFzF
 WQ7Vq1n5oEIb+wm0FD01zcZo7WdgwhQNKJ8JWV8KcGcFIgOmS+KuR006ubg==
X-Gm-Gg: AZFdTZfxNchtxRj4//D+MzRANx9PWlLoY0Up/19NWwOauAVNDVGBHEtOUYch3JKwRkQ
 Ib2cURg2PF+ZsMzz5v9qshhKHGN7mUSBwikGNkN6RTVEv9j8DFM3/iuTJjXqGSlwpZgXT1ffHhY
 TII+NXKuo+j+gRzznU+mEt8wdJ1Jxm1vuW1Avflaku/yjtWsQ1KUkFmP8uYZOkrowosQ4eURktI
 OSQglVfagrg3EbPH96998F18KTKzpukCbcphrLIEdh+ibbbiJLFu9iFGzeef2ee6Qv15UUWsgFg
 AzoVdfUbmhogjLiIjurcOxji+BVr3mAUU9JvGKSsRKMtyolUsGJdFjEfPCNp8ljWSJoAKo6nwjd
 TiMKNaq2yQgDEVzj+5nvIcqjzbDBev+1TZJfQGUaAazOAhnjLFBg6l25zRR7pXlhJpfxzf78p
X-Received: by 2002:a05:7300:3b15:b0:389:c26b:7cd2 with SMTP id
 5a478bee46e88-389c26bb601mr3310079eec.28.1796845612016; 
 Wed, 09 Dec 2026 11:46:52 -0800 (PST)
X-Received: by 2002:a05:7300:3b15:b0:389:c26b:7cd2 with SMTP id
 5a478bee46e88-389c26bb601mr3310028eec.28.1796845611521; 
 Wed, 09 Dec 2026 11:46:51 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc33a0sm10069321eec.23.2026.12.09.11.46.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 11:46:51 -0800 (PST)
Date: Wed, 9 Dec 2026 11:46:47 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 00/29] hw/arm/mpam: Add Arm MPAM emulation
Message-ID: <20261209114647.00000b78@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-1-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kbE1XOuyq6QuJfpXpO0vyUwvnx-qIuLa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NCBTYWx0ZWRfX1l7cU+3wZBa1
 Q7cy3Qtl5e430qqnVidALAwn/zjDdIzxBI0FH/RuQGDnuJZmo8DM4hBMEeIt8K/YyAXo3cOF2FY
 rdT4yKbNncGHgCOc+cNh5btsrqUDdknsWzXerFGnO0D6kM9NetNoXgvhCrQiFSQOMfTavsL+OJD
 8ol6HLhKfV5LT+IaMH5ajQ/zPBhD+vSxorce1vliy0/q+sAhbYv9YHsaxzDmqowK944XsyBX4Wc
 Vv2P2Tb8qpJFW4zagBRxhqBzyOmnVFiZf7KVHGo+4NduCnPwdMRvh26GgMVXcqOqRsgXwlMsA4P
 6JFAO0PQNm1fbmNDrILiPx78n33s56Apa9MgiGg5M5HU9vi14solNx+/2I969g2nhVQ/ICvvPCP
 j+Tj8wkkas2ZyBNL5dhjqMZ7b/10wmBvgFOHQGOiVKCrgyKoGjG0aeB+5OE8LwDGXWLku0Wxi3R
 OjiiFks23URQ/B3CKeg==
X-Proofpoint-ORIG-GUID: kbE1XOuyq6QuJfpXpO0vyUwvnx-qIuLa
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b19b02d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=bMgZ5tjhbCUJrB6B8ZEA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NCBTYWx0ZWRfX/befWATSvtBO
 KFRhEn1TmnCg4cQ66WdP1TYGQVh7Qib0B9Qyc4KyfVqdq1zQUmaA37FEmToVCkEevqOlOnLsVbW
 +PC3N9lhrWzWJCfbnFAoUkEd/C+L7LM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090074
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:57:44 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Arm MPAM (Memory System Resource Partitioning and Monitoring) allows
> partitioning and monitoring of memory-system resources.
> 
> This series adds the model for the TCG virt machine, which models
> MPAM v1.1 without the MPAM virtualization option.

Other than the few tiny things I've called out on individual patches
this is looking very nice. 

Whilst it has mostly been an LLM doing the poking for me the test suite
is passing nicely.  + when I add full parameter configuration on top
(that's a fair bit of LLM code, so not suitable for upstream)
other than the couple of tiny things I called out it looks good.

Hence for whole series (I ran the tables test as well for completeness)
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

This is very useful to us and I've privately heard of one other company
who find it useful who for 'reasons' aren't going to say so on the
mailing list.

Thanks!

Jonathan


