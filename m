Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7381606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSN7M+jx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IXLyS5ag
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYdl-0003Gk-Os; Fri, 18 Dec 2026 09:08:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeYdY-0002zr-3z
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:08:48 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xeYdT-0007yS-Dk
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 09:08:40 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BICS4rQ1633528
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 14:08:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=5YC+nRYCiBcR46hoKm0Gld
 2v0BF74NG4v0qyLt5/WPI=; b=cSN7M+jxi4Dv0fPd7RWeIIWxYdFqAMWlhZcT5A
 PYgoh71QB451JwdbvnMGmi3sF+qmWgO9YEFS+slYJ9JuFe+OyhieXNqYtOBsr/25
 XGc/urSd3hqe4xTXJh16S/cJmu3Ln5Y5SU5p6xCC1ki+6c11Px54HnaZNIw9j0r+
 vq7frXJbbiIadmjIYB7bRAmK1pr0XfxdaUIpaoT9+4Z/rwlxabw7Oc+xKuij1dmc
 8JdU65mahg+SGcMR3XCKs00YXokrs0x2XOJd5t+dCxqQQuzWrCzVwXE2OjvfV+n9
 0tvM9i8s1alA/1ice+iHnaGtiXkvYJlOtzEvNmouXNl8okIw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3rc5q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 14:08:36 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7dd85c85ee8so213297137.3
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 06:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797602915; x=1798207715; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5YC+nRYCiBcR46hoKm0Gld2v0BF74NG4v0qyLt5/WPI=;
 b=IXLyS5agds9tkrNMsO/xNifihPt7C5U9Hic74CEr49CKVYGLvEXB3B9Mh/sLJ10xi2
 VPI6e5Kkb3j2J0bEc7iW8+3+D9iSm/g8uR3FogIWrTp7Czxg8prBdEd8QjUB9n97PuVa
 Lb9qjFL4pDoUvpcwCFb/ww2PyVe+ND5lxDCzzR1rw00kc1LYrG1k0l+dUwcBiFl0rxN4
 MnwQGvim/TAamXrdfiWb2Lzw5zLUttODXMEfqxkabZlRzj8+fi/1De4IdTSlEBJ7ACzK
 z+BmUcNrJYwOiWYjxSlAR606wrejz2zkyn9pec8pcdENfAX6z0Z9UGk4XHa6cOZpCLRg
 4xRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602915; x=1798207715;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5YC+nRYCiBcR46hoKm0Gld2v0BF74NG4v0qyLt5/WPI=;
 b=bwqzIPb4IZtVec+Nk098Aufc+ax9fC+1yQwputPGaKUWGK0HGvuRC1J3/oXRBAXweH
 RK8pSc0TusrZwU+tbj2gSDvewJTtOlAVIrIngt/xawIhRlSen7pZtllpFl5MSUs3PPNw
 teHGkYvCEqq+NoNjLWAqGMv4D5uBqN+1KIRQmDJEkl5EuEYRwMF+eAaq/vxdk7awMls4
 hH1Y5rrMlFz73wx2sgxYBA9A+7ljLTrp6xobTW7ZlepI26jhpTU8BC9SoQOFJMX4Agho
 OIRQ6EVgAe5rCBeO4+LUqpBEmVAvaRDOk5PfYGLb9FNwsLa5rIOidPWHRY++k35ta3ju
 Pwqw==
X-Gm-Message-State: AB4q+uHo+qo5AR3z1InDvdbI2omlNXMNzewRD+FYZGKjcTQM6vCHUMUA
 0WOfOxf5du4dTkVTDSp7L0kn0axPXA0Fi9tex1XYqHhFyHmEgwY+82CfKxkJfFfL9WPVULv2lh1
 YKbwaF4HBZSL4g1ITAqX9gHYqwroujLMHcdS0zYpRFo9rwMGBO6bUkvc6iqMx0lZdKw==
X-Gm-Gg: AZFdTZfznJBbcHun9s349yF5xlspzuNTcuhBo0XHk78Tb2caJWpRRUh0KVvn/L5KZWY
 TfwLvm+6KzXL6SOTFozvL+jsgQecASAFNREGurjvS1fsWa4QWLZkZR8j6wqdK/fJi8qtZarkZ3N
 /nmxng2PRCtgwhxuUY7w4rB1kdDoOrSHAqSiFmZRAhjk5ckaxKGB2VqZirKegH0uQq1VRBX+iLx
 n8PcWc35Y5spgQD1/OgRIygwQQ0TdnMKM7bkaNL/XkE3wGVjWfP6ewKkVu5vxgesgLgoLFuKlXq
 qJEFj+BnQ+6zJ6G8rQW0h86kGEFGNyrEy8hgB8V8m5YrdF+OGrt4FupFc+BwyVnt2b40toIu5Vf
 IbUFVKgj2cQ0MIU3b9jQXa7rQUC7hbcLf3pCOohZ+MgUbte+5VVJepGMN1+ddeBvAaMIiDZZQDW
 G/tsydEiap7P0S9sJaiB9IPoA2
X-Received: by 2002:a05:6102:fa7:b0:7db:1b97:24b7 with SMTP id
 ada2fe7eead31-7dd6c522a12mr3088000137.36.1797602915246; 
 Fri, 18 Dec 2026 06:08:35 -0800 (PST)
X-Received: by 2002:a05:6102:fa7:b0:7db:1b97:24b7 with SMTP id
 ada2fe7eead31-7dd6c522a12mr3087922137.36.1797602914773; 
 Fri, 18 Dec 2026 06:08:34 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7ec72sm367426755e9.2.2026.12.18.06.08.33
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 18 Dec 2026 06:08:34 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.caveayland@nutanix.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>, Peter Xu <peterx@redhat.com>
Subject: [PATCH 0/4] system/dma: Documentation cleanups
Date: Fri, 18 Dec 2026 15:08:28 +0100
Message-ID: <20261218140832.4251-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: wCP1ZPmTwsai_fAsv_oHX3ZT7YeoaN_P
X-Proofpoint-GUID: wCP1ZPmTwsai_fAsv_oHX3ZT7YeoaN_P
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b253e64 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PZoF4eogbC5eS4dQLTMA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX45ruXSEsyEeN
 QjaB3VGZoW7DnL6KWvDlucjAkxYcerA7EBVWD6WCv2EFCe+53ZSsTW+eHkkkeb783iyV1dS1Vg3
 4z6TS0lWnXQpvkSP5S3kcC2MxKZr9jRtyAACbmjDPtNtdqe0jNQI8NCQWn9suNJY0pkdSDNJqYp
 9K4pMw4xrrRt8ScyoqLi/bNfc4wAu168CAJULeIQMAWuIl1Cd0OxDbXwl2nMPixOQ3DgDlTJCVT
 +cPNOT6pylf/6T2XlW7Hhx2C0x46ydn43EZC1foSKR+RfpaztJFjqmZuMKpuiP7ByaNJ+PA9ZhQ
 NiTk6pUCvwn+ANaQwtclJ8k0N2BYfUoEZQzAwwpBxNDbY+1O92YXEOHIQmhxlevHG4oqC666486
 /HOdXSYY+15nu5bBBJCoY5jnVamGgp3VXVJsGorVNnTSZLV/HzXyoX14OZcOzq/weaJNb9og2St
 QNzGt6Yt+XDhNt3zuoA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX2XXea7gmBfL+
 NeoUgtAfMfQQr82cZkKjFeIHtnDaBsU4nmCFgS4KKGiwrNyxGFHOf3/H0OqkjEKIg8z5PkGXUY8
 kaNLERNUcdjGvEHc8xO0udh5hICwAVI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Documentation notes taken while reviewing the exchanges between
Peter / Mark / Pierrick on his "remove address_space_memory from
hw/dma" series:
https://lore.kernel.org/qemu-devel/20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com/

Philippe Mathieu-Daudé (4):
  system/physmem: Advise against physical_memory_*() in new code
  system/dma: Convert dma_memory_valid() comment to kernel-doc
  system/dma: Document dma_barrier() and the _relaxed helpers
  system/dma: Mention map client retry in dma_memory_map()

 include/system/dma.h     | 55 +++++++++++++++++++++++++++++++++++++---
 include/system/physmem.h |  6 +++++
 2 files changed, 58 insertions(+), 3 deletions(-)

-- 
2.55.0


