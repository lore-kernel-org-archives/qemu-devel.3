Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BD0606A334
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WhgVb4IA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WFNhcHrg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc81m-0000XG-LG; Fri, 11 Dec 2026 16:19:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc81d-0000UG-4o
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 16:19:34 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc81Z-0007Nr-Bn
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 16:19:31 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK7NKY719372
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 21:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=fOEMhYPUVFkSvZVZdeJoGM
 tjTWaAXqvABh/gfM4EHyw=; b=WhgVb4IAvPoQYW+nGTSKqEHRQLaB2OjHGChGvP
 IuaZm1c+lxuD9qJbyb2Q7wIVItkMB6jysOUK5Kb1cM0ioZhR7bCBC7m1dw5qKDvc
 SARSZeYyp4XsXGpOGuWhfDGRrCJ6vP0Nw5ucuVjTl+LZUjiiAwsAtalMpQrHsigR
 oEvCr7sjV56nWZ8P1BugHigO9l3bdOzHEpvJiz+bd+G3QcgM6XelrrXU2Nfz7ZhM
 B1JWYYl+C7OIi2ztSMgQBgCV+xvoHNzd9FU6OeL++GYQ2wuz/r5uakjDszJF8tep
 MX3iANPtb+CqpD2GSX6jYgShGBbE89sojPDsAqiSxftyZkzA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgq2prd91-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 21:19:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-536778a8137so22992251cf.2
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797023963; x=1797628763; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fOEMhYPUVFkSvZVZdeJoGMtjTWaAXqvABh/gfM4EHyw=;
 b=WFNhcHrgguvOfggwII6bjXUzhZMnoWYCCVdGZxrdLHZaJH4LpHn0SU2vT98e4Oa8Zw
 4K4OOsVZ/KQyLhv20OuEUOTyTwkG7Ch7wCclEGUhUbSBEFrcYvmNuaOU6EPsDvROC7VG
 BxguMZm92tMiNg2hA50OIlJrcsN9M9Mu3gBLVhGM7xEB/N4MsdYxe+GU360/QTpqnEHN
 S++9JkHkFJ+LqHWJmYtvk6Am+VQ6f7hgaN735natqTehb09/ndGRePr/aksj2bvaOhTC
 LXkLcxLWZfzkiIPkzP/jEYYMRTGI/uBAuzlr1tBBnpTDLv7TUCRTn1ISl8c1nn/G+OWK
 1aAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797023963; x=1797628763;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fOEMhYPUVFkSvZVZdeJoGMtjTWaAXqvABh/gfM4EHyw=;
 b=Qr/gLrSzFluo/boF5PS25W9uXJCnbOgxrD6zq5RkWwg+IDiRKdK2MUIsjfQQLZGtw8
 zDu9pzetfwga4+fOP0OyaW5UIpnDrhtpjq/Tk7HC/30tkaSOWDEZvfcazMiDKG1CaUrQ
 4ZMCbU0uB/h/gpeLVYUY9Uxx3BiOel2a3X3GFt+9ijBJxJzteoLlqpf55K54Hdq62Bmz
 /5zHrzjwL5EIopuHJkhc46f1dbz0tscmJfviz/wx/wyg8nSUCo7FjAs5RMxZtqpGKAdP
 /1YWvMHWesDm1rG7fPcXdXSbvSxHmIZ6x9yE9snHi5K75eAi6wLcPQOVsqefpQXHLE0P
 0FMw==
X-Gm-Message-State: APuU4Z+KRC0KXkV6rzw3HoHUo94T+BoGjVw0E/Q840sfVBH2lG5eNWPc
 /DfACA3/OsPwN1UFk1i6tlcE6dY7h1CfW0VrIAwG7BaInRu7E4TlLzvTBjTqaACz6S2eZk3yIVh
 H32e7Iv0YemGb048Crd3DpwowS94jewDrdFzk9RXLZVyMKBXd5juEbD+OvFJ/j0d7sw==
X-Gm-Gg: AZFdTZcM9SVTHiwXVL+LK6VXmI41YdfqC2stk4sJybLVbQ7lHdpsZC1U/+kjrjbfEkm
 UdBpQFdsCAfYYUjjN8ry2tW3bnr81Z0LQ/wvejD4SKnhW2WnLqs0VLxDr2t/m8ROblmrjA3lRiw
 YmJMC0jF+71MTSTgAArGHcb4IXONTJLInRiprpDBToEyYW+yEtLbuJmbs4k8H8tODerSnbthjOw
 oiBxa6LwkhnJiKrajoHAStMdnUtT/iSdQp7djRdLs4ekInULt9JnvzZ2KpJZYeuxMi2Pyrg4lk7
 jQJNds4GTJ6hJKt+Nu2ypzM53OwT3ZmVXC7TqVswqugeVa/mHw/lezhvXhreBJxTL/uGT2QY6gh
 mWLuyVKmOJeF4rySIb8FCP5J5pvXh7xLlj9FglzNZ9I5/7sAw5fuspFR3udQxw3el/fW97/c0Zi
 +1RQzpi8axOcaaaCN6zqyMI3N4
X-Received: by 2002:a05:622a:1a85:b0:55d:330f:e2d6 with SMTP id
 d75a77b69052e-55e991c10d2mr63683381cf.26.1797023962938; 
 Fri, 11 Dec 2026 13:19:22 -0800 (PST)
X-Received: by 2002:a05:622a:1a85:b0:55d:330f:e2d6 with SMTP id
 d75a77b69052e-55e991c10d2mr63683021cf.26.1797023962456; 
 Fri, 11 Dec 2026 13:19:22 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7824d4sm69415865e9.7.2026.12.11.13.19.21
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 11 Dec 2026 13:19:21 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>,
 Subbaraya Sundeep <sundeep.lkml@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 0/2] target/arm: Test emcraft-sf2 UART and have stable QOM
 paths
Date: Fri, 11 Dec 2026 22:19:17 +0100
Message-ID: <20261211211920.53434-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: y1ivn6KjxoKnMFw8WXModRBu5qBIx3Te
X-Authority-Analysis: v=2.4 cv=fN+sTpae c=1 sm=1 tr=0 ts=6b1c68dc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=-QzT-rketRjhKyCdm4IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: y1ivn6KjxoKnMFw8WXModRBu5qBIx3Te
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfX6/1RPGEllM5U
 +6bIfosNdCq68msyrbgL+QIVOtcXAGYXgNxmc62cCQD9FOFDi1tozDnGGyL9TSjce3iNv7VqrW0
 4dzzxsu700IFOWgUfPivSbeygHdiwCk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4NCBTYWx0ZWRfXw989YPpWpJKU
 L8kGqHziCCjOw+9caPWA7k4e60R2zeUBGGEroA1bjLdlfCm8hcj9GNn8YS1nFgGaw+Mlh3Ju5fr
 f3q4wNWhBbDvb3W4O75tEQsMTOVV5kL5Rw2pc+Z8tFknxCDhZKvmbzkL0y46GUfUPYHp672sFtB
 vTjIGjIccWN6KZlXR4yj9DFvXDTui6bwuANIqZYKVFsG1UM3/VifHkmDTmmUKCbVrdgCpcSXtXX
 THs+kQu8oh7yidxwqWOmbFyJMLrN13b0FQBgUAoMo+z8qIOErryHQbv3R07bVpqTPxD3ekmWLuW
 4ye+dH8eXV8pACbSFurfup14rduUPS9xDRvUgsiAcgxysx91Fmi/i+QqrjiIF+AmCDIgD9/HvZg
 pb8zmf/XBz0VQiupH09X41dgGyIAwmTJQ0PvFFK4XopxL1YHWwIAW9PE8mEoMywFJsKNAIBU4tl
 z18UQq3fzw3j/aQjEqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110084
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a trivial UART qtest in boot-serial-test.c,
assign QOM parent to orphan devices (switching
to newer create_unimplemented_devices API).

Philippe Mathieu-Daudé (2):
  tests/qtest/boot-serial-test: Add the emcraft-sf2 machine
  hw/arm/msf2: Give devices a QOM parent

 hw/arm/msf2-soc.c              | 33 ++++++++++++++++++++-------------
 hw/arm/msf2-som.c              |  1 +
 tests/qtest/boot-serial-test.c | 12 ++++++++++++
 3 files changed, 33 insertions(+), 13 deletions(-)

-- 
2.55.0


