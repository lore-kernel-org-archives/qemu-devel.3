Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1084F606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RUcknpGg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W35QBM9w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYdh-0003Er-Qb; Fri, 18 Dec 2026 09:08:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeYdb-000300-6z
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:08:48 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeYdZ-0007zS-He
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:08:46 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfsVC2436754
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 14:08:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7cVia1gEKuKgCDGidondU9OjGp+Rm4TUJVJItMc8D1U=; b=RUcknpGgQsM8xIzM
 zyLi2zSwsTSwVlOC35knlaGkB1ikkb92FbHRVpX7Su+kmza6NfpfeUFmQnWaBp/b
 pghOGjVGgA58TwuQh1uTw1QGY8R964Zu+kVGzioRWKReI61DhLsKJQmlX0Unh8pi
 KILMe8czhs6lvOzjoK9+wemYebiPb/GPxq/t19YSxp41UTldh8WiPS90lyb9IEXn
 NbCCGIGVneFnxU4l1wL60lpv/R+n4Z+wwuPAenWd/UGo9mfIpSPV9UzkPEV78m+w
 94rK9eduoxM7rbOOQhB6pyE0qgu0+4U6d/4xxF+dUWrv80l7OFrMqBYcFmvjnC/i
 VH63og==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2yj9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 14:08:43 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-9a1861bbd49so271826241.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 06:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797602923; x=1798207723; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7cVia1gEKuKgCDGidondU9OjGp+Rm4TUJVJItMc8D1U=;
 b=W35QBM9wKfJb4n/rfTW+VB/YazurnucjXUi05TBnGwL+op2CU9hEg1fTXkJ5EWG5CP
 qyHnEtOIkMWbre/fiITT/hEtWLjkHk8gFTceH1HINCFtvWRZGplp0G6rqXXZ7qEFZZqH
 fuyhMj4J3rhYhnRx4tS5ha3UR6lh2NQ3NXG1kpmkxr7wuQU1fa712qPMcR2Awb+iTlaj
 ATpPPoy9A91KlyDCXNg8eS2CKtd1zR7LkoBGUnH6w0Ik7jqPRAyLoxtK0La8/HT9EkEi
 8wGlIvhQHXTOtaoZ6Ee9R7+4TzAo4jWKCFAZ3QR/wk0c6AarPG7pwvrHMKuQKezI8KOV
 j8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602923; x=1798207723;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7cVia1gEKuKgCDGidondU9OjGp+Rm4TUJVJItMc8D1U=;
 b=NYi1Vq2+WgDS0OuKv6veIhJEr3ficL4WxNZ7A4jG5ZuAk1dft1XDjb7HRVoKLT8Oof
 RFI7xz67bsFMG87JzSPxBD434JcKhP1ZeRanNe1KjByjmKbEOajyB0mmjkY5g48ajnG3
 gYwLBcr8tkVK0qQ1Kc4fEpgjJ6jmRXQcr7n6AZHe+P9dmQ4OrN6mAOI0ETvn3FfML92s
 6f4u9+WSxAziI65DmJYoSE55f4uRYJmnt6/1QbWV9nMMrNSnO7bJYoCLqokrQvKH3J5/
 B0NXdJ3ekYazwAXwAJ/IPANK3gVevpl6Ly2Q+AxAxhTu65H9BywEaFN4UXrYEWvDmoPB
 K+8g==
X-Gm-Message-State: AB4q+uFft4aPG9Xc5OFA7bLOC3jVcfSO2Hdv4S3CDOvhDRIRo1NYX3Y+
 /0vP0sT1YSqOeqmSyPFYCOIDaL+w+PyICD4+Cp2zQyn8Ebio6QAJPv53kHNWhaYvTimIj/hjbOD
 HXUnn6jVOUeujvdnACq9xDscJbgZohpNQM3pCzUUhzzfGScOp6z3LtuMfA80nzmCJMw==
X-Gm-Gg: AZFdTZf892JDwhsfZoNcru/77sSQXgSUmMTxuxPI59MIBjRI9d+yZSUoPGKWu4D0iGO
 zgc3dxan5Up1xVG6zSu4PMMZcK6ACR8N+SXUx2yhus6mgTHqekCv9BMJcSZmYCVyKug9Y74od3Y
 /6TJgMEl8N2JBkjdhjBTjPv5yPaKg8v4yl4Xz1/TbM5DbvSSkXsY2E1nKWqyu616YBrStIt6HXt
 VhCtwTx/HTDSMurqSLuj43+sHSv+5gUMt783IvomR2bWWuekkgzagp+lbbqTjzxDofENJpzay/x
 QcAPIQ0H8celkv6FwfzxQy7S1aYHvkBaCvNwzh5usXs+xj1P5JDNnX9w2MPuNW55TJzvrzKRShq
 wFEtE5olDpNtDzlJpi5iNdAgm+KlhHi21rHUY1PkenC0EKLcOheGRzmIuMLtJqFI9Jg0HnyT0Ip
 /Q26bkZ7yvEJiKdXn7IhsAxGph
X-Received: by 2002:a05:6102:f97:b0:7a6:cd7e:72db with SMTP id
 ada2fe7eead31-7dd6c357fc1mr2558040137.26.1797602922345; 
 Fri, 18 Dec 2026 06:08:42 -0800 (PST)
X-Received: by 2002:a05:6102:f97:b0:7a6:cd7e:72db with SMTP id
 ada2fe7eead31-7dd6c357fc1mr2557991137.26.1797602921862; 
 Fri, 18 Dec 2026 06:08:41 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c8e6f9bsm18928386f8f.54.2026.12.18.06.08.40
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 06:08:41 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, Peter Xu <peterx@redhat.com>
Subject: [PATCH 1/4] system/physmem: Advise against physical_memory_*() in new
 code
Date: Fri, 18 Dec 2026 15:08:29 +0100
Message-ID: <20261218140832.4251-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218140832.4251-1-philmd@oss.qualcomm.com>
References: <20261218140832.4251-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b253e6b cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=je5kEs462Bz8ys3LGw8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX53H8mQoX9cP0
 Omxm+c/TlXHtQqSfYsMCootu2Hx2oUj0SJWCYXPVIxwmhQ+PuXLGmJuX7/UYwIBEJSZ0flHOD1f
 RUi39SPjwHOl98iKr16NyLRSd3oejB+kbMKhfoX8L0SUAwVo2//iZliJxJjSSm4mGQ+vrjmBbjg
 i3S9d9v64SccJiZD5j4sEYYcpguMqP6zDXTg+D/RVih5yUMBbJ0vpxz4Uy+I43HN4L1QHissOu6
 WinxiCKW9KW8sbHULR81vqi1+yTkxVfI7QfzDGilYnsed0C6oOKrPmU5PI819hb1siQke2OWFSA
 8NEuliY48NEoUyuh6Dxz5K1wBxmWzUkG4wZmdoLwm78v7WAOIAUG865w59Qi9mF81KpAKJcH8+S
 0Z0kybuzWkFTz5vB+XLmTJppJBfG9pZpl5m8SlOs7B+Nz4Tbzw33ehPfdj7Hahx/SsCAdPQPhdM
 LKf92As3e9AyGKOBp0g==
X-Proofpoint-ORIG-GUID: -glHgUrJwxgWiTs5ZWiGrJNBA1FOhBnR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX8k0KxggRod4g
 83OTpPhGLpOs7dtxwUVyDAPx+z44l170bp8SxySZ3vPfMRT9j5MoUIg2nuzm5MDbsq+BqHXrXNo
 Cz2/ZZUffzY2L8cfCWANsHjljXM5RTI=
X-Proofpoint-GUID: -glHgUrJwxgWiTs5ZWiGrJNBA1FOhBnR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 54ec3bf9da8e ("system: Document cpu_physical_memory_*()
declarations") updated docs/devel/loads-stores.rst to recommend
address_space_*() on an AddressSpace a device owns, and mark
physical_memory_read() and physical_memory_write() as legacy.
Remind that information in each method documentation.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/system/physmem.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/system/physmem.h b/include/system/physmem.h
index c47b378025cb..093cb92ab6a6 100644
--- a/include/system/physmem.h
+++ b/include/system/physmem.h
@@ -42,6 +42,9 @@ void physical_memory_unmap(void *buffer, hwaddr len,
  *
  * This function access the legacy global #address_space_memory address
  * space and does not say whether the operation succeeded or failed.
+ * Avoid in new code: use address_space_read() on an #AddressSpace the
+ * device owns. See the "physical_memory_*" section of
+ * docs/devel/loads-stores.rst.
  *
  * @addr: address within the legacy global address space
  * @buf: buffer with the data transferred
@@ -54,6 +57,9 @@ void physical_memory_read(hwaddr addr, void *buf, hwaddr len);
  *
  * This function access the legacy global #address_space_memory address
  * space and does not say whether the operation succeeded or failed.
+ * Avoid in new code: use address_space_write() on an #AddressSpace the
+ * device owns. See the "physical_memory_*" section of
+ * docs/devel/loads-stores.rst.
  *
  * @addr: address within the legacy global address space
  * @buf: buffer with the data transferred
-- 
2.55.0


