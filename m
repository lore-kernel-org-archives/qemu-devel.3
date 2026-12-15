Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC88606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ah6tHdbe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdLrN-0003Eb-UK; Tue, 15 Dec 2026 01:18:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xdLrL-0003Cz-9W; Tue, 15 Dec 2026 01:17:59 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xdLrJ-0005qp-MU; Tue, 15 Dec 2026 01:17:58 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3UUwl2245206; Tue, 15 Dec 2026 06:17:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=A+XWvx
 wBDKuyYKqq6OkdMsOwzfFvK5DhL0a70pTavBM=; b=ah6tHdbeWIHta09E7pVxSy
 huCpEqLkK3g6uEz2+LXDjBv9X/HZzQIyZlpI5SElC+5ZCL4jos8I8GdVzYq7tiDd
 nt3YB3HU/gR2G49gxoMa9Km50wJUzNvR51mytb50GhsjjuheNPoD53Q6a/8f8prQ
 Bq/2Wl77AdILHbJqF9h55Knn2Yg24MzRsl7IXnP9lOb06VzP+/Ke3TRATSuwEpRm
 Pg8hLOgep8RdbdxVkTNhqnVhqSG/QoL+RVgU1MBjHt6KJlyFDkHzifJS4fPvAive
 q6EvE7nzuVEnNW23Pc74Js3hCVsxMEyZF2nwEwTAVRmJxpoU18EhTzW40z8p8v9g
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfn7e3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 06:17:54 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BF3JIsM2976924; Tue, 15 Dec 2026 06:17:53 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h05p7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 15 Dec 2026 06:17:53 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BF6Hrgn19530276
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 15 Dec 2026 06:17:53 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E784B58058;
 Tue, 15 Dec 2026 06:17:52 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B85E658059;
 Tue, 15 Dec 2026 06:17:50 +0000 (GMT)
Received: from [9.87.137.58] (unknown [9.87.137.58])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 15 Dec 2026 06:17:50 +0000 (GMT)
Message-ID: <5c3f115c-1fbe-4e4a-87e4-2dcef7f5d270@linux.ibm.com>
Date: Tue, 15 Dec 2026 07:17:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 09/10] virtio-blk-test: Test long-serial property
To: Kevin Wolf <kwolf@redhat.com>, qemu-block@nongnu.org
Cc: hreitz@redhat.com, stefanha@redhat.com, mst@redhat.com, cohuck@redhat.com, 
 rjones@redhat.com, afishman@redhat.com, atolani@redhat.com,
 manos.pitsidianakis@linaro.org, pkrempa@redhat.com, qemu-devel@nongnu.org
References: <20261214223600.183165-1-kwolf@redhat.com>
 <20261214223600.183165-10-kwolf@redhat.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261214223600.183165-10-kwolf@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: D2R_EKxv2OcJ5e137f1P7_tlqh6k1GXI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMyBTYWx0ZWRfX2Xo5boCY78gf
 egJBE3vB334/WTbnEW/uw/DGFAlk81gsKb0NAmV+LO33qpgO0gIg48lWRaGZ9FA5Cp7u2W0hoMu
 PA9Wao74CQvBKcqFacnaIKWHMLXdGBs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMyBTYWx0ZWRfXwpCRgYKtIJGS
 R4oCdD3JPVKRqVvQZqXzUTNJCZJjvOoupOP5UsYY2+RRdz07QWx7Alkiz2K0RCwuzWAkiuudRGN
 MdOGS7gXMCrlHOaviEft5QmiUi5KjFKfHSoqftXRPNkcHZMwrNyO14hBHzLnaAq7OQNNCW+ODnL
 rbiajcQbRe6zyR2xmuiLXEYaPIHqhgsve3ZNpFMN3Nbv6HpcJ551T/26MpkSN7uXhXPIdNvMdWR
 5qIbuICErbiBiI1a2ify+IHpf/gRD7P+vvfqJFUc6ON+OLA/0iJpWOjXWC1rdeuO/avy5CLKsbG
 r1alITJsW5E+GGyKF7YhhGFgEuAlIjFa0hbY31nKoVTk5OayJmxVuuhq4bZcy/vtCWIYrTezC0G
 Bcd4ChBYxB46HUxm8c8MjWrxfJrpUyXRVAQszL8hJjVU0bDHA8JGSsrgqnOmshU0QJtv2CIApvC
 BA/xHZT2qfEulCbOM3w==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b20db92 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=20KFwNOVAAAA:8
 a=lHyGcuVbu-iAXGzpeQ8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: D2R_EKxv2OcJ5e137f1P7_tlqh6k1GXI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150023
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=borntraeger@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 14.12.26 um 23:35 schrieb Kevin Wolf:
> Add test cases for long serials: Check that the full serial is
> accessible with VIRTIO_BLK_F_EXT_GET_ID enabled, that it has to be read
> in full (short buffers are an error), and that an error is returned and
> the buffer cleared without the feature flag.
> 
> AI-used-for: tests
> Signed-off-by: Kevin Wolf <kwolf@redhat.com>
> ---
>   tests/qtest/virtio-blk-test.c | 24 ++++++++++++++++++++++++
>   1 file changed, 24 insertions(+)
> 
> diff --git a/tests/qtest/virtio-blk-test.c b/tests/qtest/virtio-blk-test.c
> index c1e0a73c839..db54a8853f9 100644
> --- a/tests/qtest/virtio-blk-test.c
> +++ b/tests/qtest/virtio-blk-test.c
> @@ -922,6 +922,30 @@ static const VirtioBlkGetIdTest get_id_tests[] = {
>           .id_type = VIRTIO_BLK_ID_SERIAL + 42,
>           .buf_len = 25,
>           .expected_status = VIRTIO_BLK_S_UNSUPP,
> +    }, {
> +        .name = "get_id/ext_serial_long",
> +        .device_opts = "long-serial=on,serial=012345678901234567890123456789",
> +        .extra_features = 1ull << VIRTIO_BLK_F_EXT_GET_ID,
> +        .buf_len = 35,
> +        .expected_string = "012345678901234567890123456789",
> +        .expected_zeros = 1,
> +        .expected_config_len = 30,

We now support 255 bytes?
Shouldnt we test that length as well?

