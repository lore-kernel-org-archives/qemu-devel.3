Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8278606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bn9eW1qk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WHuGWZay
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0sH-0002jK-Rx; Wed, 16 Dec 2026 21:05:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sB-0002gd-IN
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:36 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0s9-0008RM-LS
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:35 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNuP5P1747685
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0vkxkZtdl/pOFpXivqOzPPjDJMBZtkE0Ya21LP8l6i0=; b=bn9eW1qkrlhNRwL3
 TRrwTxnYXGVe4oEqcSeh35CQm7TfAQet89TvrOA02YNqlXfpjaQG9xwOLUh7Ka0o
 mY6h0xUBV1EdXfjUv2RSVV4Rq5T6XG/eQA6Cp9lWrZSbvDRU1dpm6yZalbVP4W0C
 thanJa3DyUzTApV2wQyZq30CidHvcwmUyb71DVtUUtiKl2v+Po0iq+8N9gqE+48W
 haB4xJNNet277+3V3x3zA5X95DFWr8d6BJCeqLsjIyvgBEgvqxFrE34G9kgJkbNQ
 cQ/mXrSsXCOiWmYznllIxk0oGuEQDr1teZfW0HOLxd3g7mzRBGH44NyE8MQMfQhm
 C2H4AA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e1k50-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-389fc8cd3c2so232139eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473132; x=1798077932; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0vkxkZtdl/pOFpXivqOzPPjDJMBZtkE0Ya21LP8l6i0=;
 b=WHuGWZayUBIhC5qf532KxIpj2IjU4+xiwZowKKFet145FkNdeOLwHpc7noVcn4G8cL
 dsNkRhFGmkhYfpxbn2RwGQc12el1S0qyhvbgnUCWbBKeeaesvQRu3a415D5ieOxuHOoQ
 dGjJtKnY4U10zb/Px3zbFquqMVvI08rgyn7OnwsAo4MFgMKLH4fK5F/2i2WlEWWEPNMN
 CNHjiokvnazv+NZ43CnR/RVd6/WbXHj0X/sI2BYgW7ZHbJxBH7l64kJY/xAsHclpE3ez
 fCMp1NNMs87yZXGSuJ27o40RRL9QmmbB4AAoxYeJRE7Ob71rpGRlkO72SAe41i1sldbB
 mJIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473132; x=1798077932;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0vkxkZtdl/pOFpXivqOzPPjDJMBZtkE0Ya21LP8l6i0=;
 b=oL2r+YHJcsARzG/ebrqz5IYODlkVEKJ96uJ/cWrVMcRFAFFJ0j1GVyT8wu1uSmbZ7l
 sLWg+iugv1np9OAMbj6V8NmJD8HftCRnHJnWmqXKvPEkREIUEd6x+oU0Eehx/oiEjA4e
 2axeIlTfcZ6ebhi1b7r4ueLaFQjAOhcenBmbY5K1/H5Nu0cPB1nLK/fAHVMPep5Vu0Nj
 hZD1oXzQXLqv66Dh5one4ediLQawvretvFBvTZeA621HxGMTbvFA0EcSDZ16jGo5P/7M
 sJFuX60aXwGeT5b3UnhxxglIsNq09Kks0KlKaN8wB6/CrGGO3ClBgDTfS29vpJoKhxRC
 Qlug==
X-Gm-Message-State: AB4q+uF1e+72HskS053PrNmy/sefHJ84TY/iaeVzIApS4xL9AMW5W+Yr
 wV4ZTnB/myTbccKqRG7+1TY1rN9NUe6g1DP/kXsKgdVrUIi1MN8XWtnx6TmxCCD1TYQw5rjV5P0
 p0StWeYGraTCe5B3OcETsvd4UC/aI+KtSDpW6G2AcuOLx+3c3TsGSwFST1SmOxg4XZw==
X-Gm-Gg: AZFdTZfBkqBkya9Q5y5TwPz/33bBmAiCye7uk5zAw4ftiXknyvnwNr63JsirtUyzDCW
 +/4R1b8ZlLyRUzT2vKROeCMpc/vDznC/pekGbdSBlW4LF+5t/al0SNV95ysdLG/CbZZHMAiotWk
 mpJgoArNHRUcPQPB7qR5rbhE3Vgn68+UMbvNMCZlB7rb5psIYexXrYVDa1QX5DALOAYWRJ8/GyX
 pP4ygLLM1SuuRxsFdgsBu6tnjbVgudRXA7JQxgFLEcKI0YEjglArI7XdVQd0u8EJzxxBtudUzZI
 OJIngB5RliCQ91jwRQDBdoD/KYl9VQBykXCe8BLoJiqkVhPFBkFD2AxuPiijUAPXHjp2RIw4gl6
 6vFvVPVhtwNnmA4wp9xaRMyfHg3XuC6L0ChqmE4BzTyvHP5nuMld3dWCXYU0/6pkLFrLHkIwERO
 PJRrA882sUxcJCyqruDNjp7utS3NfAeILH
X-Received: by 2002:a05:7300:80d0:b0:386:c960:278 with SMTP id
 5a478bee46e88-38a725d9bd2mr284262eec.17.1797473131581; 
 Wed, 16 Dec 2026 18:05:31 -0800 (PST)
X-Received: by 2002:a05:7300:80d0:b0:386:c960:278 with SMTP id
 5a478bee46e88-38a725d9bd2mr284225eec.17.1797473130856; 
 Wed, 16 Dec 2026 18:05:30 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:30 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com, qemu-stable@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 11/35] target/hexagon: fix vmax and vmin of NaNs
Date: Wed, 16 Dec 2026 18:04:39 -0800
Message-Id: <20261217020503.579134-12-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23436c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=9F6NLiX8253_6juXJYQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: lcpIPY9y36xmmtNiiGEfWng45upaQ8IM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfXzUK8ncvRXXyj
 hZwrlVHwkYv6uSSjDcwqIbYXF6xC4FW2cjlZ6oHJElrY5M8kDUacm/n/axCr2CzcioDGqu4vyxy
 2HgryqVNFUVwrINmiWAViqIhl3Fjs4M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX8OKmwcrv/SG2
 +oj2LKTwsqS+bafcaB2bcVKOhALqtiB1xuQPpx2xC787Iz0iuPZUV2siR5l5GHMynUYAX98LNI1
 HBbBKy/NlU5Iwo+AX5dslExoaQ9UVT7+Ceo+DOMwIhhezWl4NUkoU3ijMdjEL98kk0YB83U2Gfh
 EsnVnQ0PJNqliAyTdq4NlbgLB5DjeJa8qLXtrm9f1kuLiye5lrBKmQJ1c8Bmepz7z/lDZFNQv8g
 0mH6lu511LXR33RuHM/qrMa8ufDttatxUwdRo4PDAlYvYnsdCshSRf+Ahxcle2FzbuYGLaXL/VG
 DoiXwPT2wngotCp6b8DIb20KDNXIh0ewFpRy3Y/4YllqjWJo/XWe+l02MCE6ID/V+ofChVodQmJ
 oJZvEx7mCkaehC803wNJIW0MjjB2cht8lsrA0Q1z3V3OLF8/CUL867CeWzPH3nuH7Cjvbh9lrkr
 dJJvMSMBIkf2MRB7/Aw==
X-Proofpoint-ORIG-GUID: lcpIPY9y36xmmtNiiGEfWng45upaQ8IM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170008
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

QSBOYU4gb3BlcmFuZCBtdXN0IGdpdmUgYSBOYU4gb2YgYWxsIG9uZXMsIHdpdGggdGhlIHNpZ24g
b2YgdGhlIE5hTi4gIElmCnRoZSBvcGVyYW5kcyBhcmUgTmFOcyBvZiBib3RoIHNpZ25zLCB0aGUg
bWF4aW11bSBpcyB0aGUgK05hTiBhbmQgdGhlCm1pbmltdW0gaXMgdGhlIC1OYU4uCgpGaXhlczog
Mjg0M2ZjNWZlYjUzICgidGFyZ2V0L2hleGFnb246IGFkZCB2NjggSFZYIElFRUUgZmxvYXQgbWlu
L21heCBpbnNucyIpCkNjOiBxZW11LXN0YWJsZUBub25nbnUub3JnClJldmlld2VkLWJ5OiBQaWVy
cmljayBCb3V2aWVyIDxwaWVycmljay5ib3V2aWVyQG9zcy5xdWFsY29tbS5jb20+ClNpZ25lZC1v
ZmYtYnk6IEJyaWFuIENhaW4gPGJyaWFuLmNhaW5Ab3NzLnF1YWxjb21tLmNvbT4KLS0tCiB0YXJn
ZXQvaGV4YWdvbi9tbXZlYy9odnhfaWVlZV9mcC5jIHwgMzkgKysrKysrKysrKystLS0tLS0tLS0K
IHRlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYyAgICAgfCA1OSArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysKIDIgZmlsZXMgY2hhbmdlZCwgODEgaW5zZXJ0aW9ucygrKSwgMTcgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X2llZWVfZnAu
YyBiL3RhcmdldC9oZXhhZ29uL21tdmVjL2h2eF9pZWVlX2ZwLmMKaW5kZXggYmU4YmM5Yjk0ODUu
LjY2NmU4NGNkMjljIDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9tbXZlYy9odnhfaWVlZV9m
cC5jCisrKyBiL3RhcmdldC9oZXhhZ29uL21tdmVjL2h2eF9pZWVlX2ZwLmMKQEAgLTI3LDQ3ICsy
Nyw1MiBAQCBmbG9hdDMyIGZwX3ZkbXB5KGZsb2F0MTYgYTEsIGZsb2F0MTYgYTIsIGZsb2F0MTYg
YTMsIGZsb2F0MTYgYTQsCiAjZGVmaW5lIGZsb2F0MTZfaXNfcG9zX25hbihYKSAoZmxvYXQxNl9p
c19hbnlfbmFuKFgpICYmICFmbG9hdDE2X2lzX25lZyhYKSkKICNkZWZpbmUgZmxvYXQxNl9pc19u
ZWdfbmFuKFgpIChmbG9hdDE2X2lzX2FueV9uYW4oWCkgJiYgZmxvYXQxNl9pc19uZWcoWCkpCiAK
LS8qIFFmbG9hdCBtaW4vbWF4IHRyZWF0ICtOYU4gYXMgZ3JlYXRlciB0aGFuICtJTkYgYW5kIC1O
YU4gYXMgc21hbGxlciB0aGFuIC1JTkYgKi8KKy8qCisgKiBRZmxvYXQgbWluL21heCB3aXRoIGEg
TmFOIG9wZXJhbmQgZ2l2ZSBhIE5hTiB3aXRoIGFsbCBvbmVzIGFzIGl0cyBwYXlsb2FkLAorICog
d2hhdGV2ZXIgdGhlIG90aGVyIG9wZXJhbmQgaXMuICArTmFOIGNvdW50cyBhcyBncmVhdGVyIHRo
YW4gK0lORiBhbmQgLU5hTgorICogYXMgc21hbGxlciB0aGFuIC1JTkYsIHNvIGlmIHRoZXJlIGFy
ZSBOYU5zIG9mIGJvdGggc2lnbnMgdGhlIG1heGltdW0gaXMKKyAqIHRoZSArTmFOIGFuZCB0aGUg
bWluaW11bSBpcyB0aGUgLU5hTi4KKyAqLwogZmxvYXQzMiBxZl9tYXhfc2YoZmxvYXQzMiBhMSwg
ZmxvYXQzMiBhMiwgZmxvYXRfc3RhdHVzICpmcF9zdGF0dXMpCiB7Ci0gICAgaWYgKGZsb2F0MzJf
aXNfcG9zX25hbihhMSkgfHwgZmxvYXQzMl9pc19uZWdfbmFuKGEyKSkgewotICAgICAgICByZXR1
cm4gYTE7CisgICAgaWYgKGZsb2F0MzJfaXNfcG9zX25hbihhMSkgfHwgZmxvYXQzMl9pc19wb3Nf
bmFuKGEyKSkgeworICAgICAgICByZXR1cm4gbWFrZV9mbG9hdDMyKDB4N2ZmZmZmZmYpOwogICAg
IH0KLSAgICBpZiAoZmxvYXQzMl9pc19wb3NfbmFuKGEyKSB8fCBmbG9hdDMyX2lzX25lZ19uYW4o
YTEpKSB7Ci0gICAgICAgIHJldHVybiBhMjsKKyAgICBpZiAoZmxvYXQzMl9pc19uZWdfbmFuKGEx
KSB8fCBmbG9hdDMyX2lzX25lZ19uYW4oYTIpKSB7CisgICAgICAgIHJldHVybiBtYWtlX2Zsb2F0
MzIoMHhmZmZmZmZmZik7CiAgICAgfQogICAgIHJldHVybiBmbG9hdDMyX21heChhMSwgYTIsIGZw
X3N0YXR1cyk7CiB9CiAKIGZsb2F0MzIgcWZfbWluX3NmKGZsb2F0MzIgYTEsIGZsb2F0MzIgYTIs
IGZsb2F0X3N0YXR1cyAqZnBfc3RhdHVzKQogewotICAgIGlmIChmbG9hdDMyX2lzX3Bvc19uYW4o
YTEpIHx8IGZsb2F0MzJfaXNfbmVnX25hbihhMikpIHsKLSAgICAgICAgcmV0dXJuIGEyOworICAg
IGlmIChmbG9hdDMyX2lzX25lZ19uYW4oYTEpIHx8IGZsb2F0MzJfaXNfbmVnX25hbihhMikpIHsK
KyAgICAgICAgcmV0dXJuIG1ha2VfZmxvYXQzMigweGZmZmZmZmZmKTsKICAgICB9Ci0gICAgaWYg
KGZsb2F0MzJfaXNfcG9zX25hbihhMikgfHwgZmxvYXQzMl9pc19uZWdfbmFuKGExKSkgewotICAg
ICAgICByZXR1cm4gYTE7CisgICAgaWYgKGZsb2F0MzJfaXNfcG9zX25hbihhMSkgfHwgZmxvYXQz
Ml9pc19wb3NfbmFuKGEyKSkgeworICAgICAgICByZXR1cm4gbWFrZV9mbG9hdDMyKDB4N2ZmZmZm
ZmYpOwogICAgIH0KICAgICByZXR1cm4gZmxvYXQzMl9taW4oYTEsIGEyLCBmcF9zdGF0dXMpOwog
fQogCiBmbG9hdDE2IHFmX21heF9oZihmbG9hdDE2IGExLCBmbG9hdDE2IGEyLCBmbG9hdF9zdGF0
dXMgKmZwX3N0YXR1cykKIHsKLSAgICBpZiAoZmxvYXQxNl9pc19wb3NfbmFuKGExKSB8fCBmbG9h
dDE2X2lzX25lZ19uYW4oYTIpKSB7Ci0gICAgICAgIHJldHVybiBhMTsKKyAgICBpZiAoZmxvYXQx
Nl9pc19wb3NfbmFuKGExKSB8fCBmbG9hdDE2X2lzX3Bvc19uYW4oYTIpKSB7CisgICAgICAgIHJl
dHVybiBtYWtlX2Zsb2F0MTYoMHg3ZmZmKTsKICAgICB9Ci0gICAgaWYgKGZsb2F0MTZfaXNfcG9z
X25hbihhMikgfHwgZmxvYXQxNl9pc19uZWdfbmFuKGExKSkgewotICAgICAgICByZXR1cm4gYTI7
CisgICAgaWYgKGZsb2F0MTZfaXNfbmVnX25hbihhMSkgfHwgZmxvYXQxNl9pc19uZWdfbmFuKGEy
KSkgeworICAgICAgICByZXR1cm4gbWFrZV9mbG9hdDE2KDB4ZmZmZik7CiAgICAgfQogICAgIHJl
dHVybiBmbG9hdDE2X21heChhMSwgYTIsIGZwX3N0YXR1cyk7CiB9CiAKIGZsb2F0MTYgcWZfbWlu
X2hmKGZsb2F0MTYgYTEsIGZsb2F0MTYgYTIsIGZsb2F0X3N0YXR1cyAqZnBfc3RhdHVzKQogewot
ICAgIGlmIChmbG9hdDE2X2lzX3Bvc19uYW4oYTEpIHx8IGZsb2F0MTZfaXNfbmVnX25hbihhMikp
IHsKLSAgICAgICAgcmV0dXJuIGEyOworICAgIGlmIChmbG9hdDE2X2lzX25lZ19uYW4oYTEpIHx8
IGZsb2F0MTZfaXNfbmVnX25hbihhMikpIHsKKyAgICAgICAgcmV0dXJuIG1ha2VfZmxvYXQxNigw
eGZmZmYpOwogICAgIH0KLSAgICBpZiAoZmxvYXQxNl9pc19wb3NfbmFuKGEyKSB8fCBmbG9hdDE2
X2lzX25lZ19uYW4oYTEpKSB7Ci0gICAgICAgIHJldHVybiBhMTsKKyAgICBpZiAoZmxvYXQxNl9p
c19wb3NfbmFuKGExKSB8fCBmbG9hdDE2X2lzX3Bvc19uYW4oYTIpKSB7CisgICAgICAgIHJldHVy
biBtYWtlX2Zsb2F0MTYoMHg3ZmZmKTsKICAgICB9CiAgICAgcmV0dXJuIGZsb2F0MTZfbWluKGEx
LCBhMiwgZnBfc3RhdHVzKTsKIH0KZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9h
dF92ODEuYyBiL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYwppbmRleCBiNmM4YTJlMDRh
OC4uNjVkOTgwZTU1ZWUgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEu
YworKysgYi90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMKQEAgLTk1LDYgKzk1LDY0IEBA
IHN0YXRpYyB2b2lkIHRlc3RfcWYzMih2b2lkKQogICAgIGNoZWNrX291dHB1dF93KF9fTElORV9f
LCAzKTsKIH0KIAorLyoKKyAqIFRoZSBtYXhpbXVtIGFuZCB0aGUgbWluaW11bSB3aXRoIGEgTmFO
IGlzIGEgTmFOIG9mIGFsbCBvbmVzLCBvZiB0aGUgc2lnbgorICogb2YgdGhlIE5hTiwgYW5kIGZv
ciBOYU5zIG9mIGJvdGggc2lnbnMgaXQgaXMgdGhlIG9uZSB0aGF0IHRoZSBvcmRlciBvZiB0aGUK
KyAqIE5hTnMgZ2l2ZXM6ICtOYU4gaXMgdGhlIG1heGltdW0gYW5kIC1OYU4gaXMgdGhlIG1pbmlt
dW0uCisgKi8KK3N0YXRpYyB2b2lkIHRlc3Rfdm1heF92bWluX25hbih2b2lkKQoreworICAgIGFz
bSB2b2xhdGlsZSgKKyAgICAgICAgInIwID0gIzB4M2Y4MDAwMDBcbiIKKyAgICAgICAgInYxID0g
dnNwbGF0KHIwKVxuIgorICAgICAgICAicjAgPSAjMHg3ZmMwMDAwMFxuIgorICAgICAgICAidjIg
PSB2c3BsYXQocjApXG4iCisgICAgICAgICJyMCA9ICMweGZmYzAwMDAwXG4iCisgICAgICAgICJ2
MyA9IHZzcGxhdChyMClcbiIKKyAgICAgICAgInY0LnNmID0gdm1heCh2MS5zZiwgdjMuc2YpXG4i
CisgICAgICAgICJ2NS5zZiA9IHZtaW4odjEuc2YsIHYyLnNmKVxuIgorICAgICAgICAidjYuc2Yg
PSB2bWF4KHYyLnNmLCB2My5zZilcbiIKKyAgICAgICAgInY3LnNmID0gdm1pbih2Mi5zZiwgdjMu
c2YpXG4iCisgICAgICAgICJ2bWVtdSglW291dDBdKSA9IHY0XG4iCisgICAgICAgICJ2bWVtdSgl
W291dDFdKSA9IHY1XG4iCisgICAgICAgICJ2bWVtdSglW291dDJdKSA9IHY2XG4iCisgICAgICAg
ICJ2bWVtdSglW291dDNdKSA9IHY3XG4iCisgICAgICAgICJyMCA9ICMweDNjMDAzYzAwXG4iCisg
ICAgICAgICJ2MSA9IHZzcGxhdChyMClcbiIKKyAgICAgICAgInIwID0gIzB4N2UwMDdlMDBcbiIK
KyAgICAgICAgInYyID0gdnNwbGF0KHIwKVxuIgorICAgICAgICAicjAgPSAjMHhmZTAwZmUwMFxu
IgorICAgICAgICAidjMgPSB2c3BsYXQocjApXG4iCisgICAgICAgICJ2NC5oZiA9IHZtYXgodjEu
aGYsIHYzLmhmKVxuIgorICAgICAgICAidjUuaGYgPSB2bWluKHYxLmhmLCB2Mi5oZilcbiIKKyAg
ICAgICAgInY2LmhmID0gdm1heCh2Mi5oZiwgdjMuaGYpXG4iCisgICAgICAgICJ2Ny5oZiA9IHZt
aW4odjIuaGYsIHYzLmhmKVxuIgorICAgICAgICAidm1lbXUoJVtvdXQ0XSkgPSB2NFxuIgorICAg
ICAgICAidm1lbXUoJVtvdXQ1XSkgPSB2NVxuIgorICAgICAgICAidm1lbXUoJVtvdXQ2XSkgPSB2
NlxuIgorICAgICAgICAidm1lbXUoJVtvdXQ3XSkgPSB2N1xuIgorICAgICAgICA6CisgICAgICAg
IDogW291dDBdICJyIigmb3V0cHV0WzBdKSwgW291dDFdICJyIigmb3V0cHV0WzFdKSwKKyAgICAg
ICAgICBbb3V0Ml0gInIiKCZvdXRwdXRbMl0pLCBbb3V0M10gInIiKCZvdXRwdXRbM10pLAorICAg
ICAgICAgIFtvdXQ0XSAiciIoJm91dHB1dFs0XSksIFtvdXQ1XSAiciIoJm91dHB1dFs1XSksCisg
ICAgICAgICAgW291dDZdICJyIigmb3V0cHV0WzZdKSwgW291dDddICJyIigmb3V0cHV0WzddKQor
ICAgICAgICA6ICJyMCIsICJ2MSIsICJ2MiIsICJ2MyIsICJ2NCIsICJ2NSIsICJ2NiIsICJ2NyIs
ICJtZW1vcnkiKTsKKworICAgIGV4cGVjdF93KDAsIDB4ZmZmZmZmZmYpOworICAgIGV4cGVjdF93
KDEsIDB4N2ZmZmZmZmYpOworICAgIGV4cGVjdF93KDIsIDB4N2ZmZmZmZmYpOworICAgIGV4cGVj
dF93KDMsIDB4ZmZmZmZmZmYpOworICAgIGNoZWNrX291dHB1dF93KF9fTElORV9fLCA0KTsKKyAg
ICBmb3IgKGludCBpID0gMDsgaSA8IDQ7IGkrKykgeworICAgICAgICBvdXRwdXRbaV0gPSBvdXRw
dXRbNCArIGldOworICAgIH0KKyAgICBleHBlY3RfaCgwLCAweGZmZmYpOworICAgIGV4cGVjdF9o
KDEsIDB4N2ZmZik7CisgICAgZXhwZWN0X2goMiwgMHg3ZmZmKTsKKyAgICBleHBlY3RfaCgzLCAw
eGZmZmYpOworICAgIGNoZWNrX291dHB1dF9oKF9fTElORV9fLCA0KTsKK30KKwogLyoKICAqIFRo
ZSBleHBvbmVudCBvZiB0aGUgTmFOcyBhbmQgaW5maW5pdGllcyBvZiBxZjE2OiBhIG5lZ2F0aXZl
IG9uZSBpcyBhIHFmMTYKICAqIHZhbHVlIHdpdGggdGhlIHNpZ24gYml0IHNldCwgd2hpY2ggbXVz
dCBub3QgYmUgZXh0ZW5kZWQgdG8gbW9yZSB0aGFuIDE2IGJpdHMuCkBAIC01NzgsNiArNjM2LDcg
QEAgaW50IG1haW4oKQogICAgIHRlc3RfcWYzMigpOwogICAgIHRlc3RfcWZfbmVnYXRpdmVfcG93
ZXJfb2ZfdHdvKCk7CiAgICAgdGVzdF9xZjE2X2lsb2cyX25hbl9pbmYoKTsKKyAgICB0ZXN0X3Zt
YXhfdm1pbl9uYW4oKTsKICAgICB0ZXN0X3FmMzJfYmZfY29udmVyc2lvbigpOwogICAgIHRlc3Rf
cWZfemVyb19uZWdhdGl2ZSgpOwogICAgIHRlc3RfcWZfZW5jb2RpbmcoKTsKLS0gCjIuMzQuMQoK

