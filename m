Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F92606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 01:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=WZvh/iiH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbSlG-0003Xa-Et; Wed, 09 Dec 2026 20:15:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xbSl0-0003VB-6s; Wed, 09 Dec 2026 20:15:42 -0500
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xbSkw-0001Hv-FV; Wed, 09 Dec 2026 20:15:37 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=fF87KZQPHcBUkukSpch4mIfsgHpxGWeqixXDVKdHUFU=;
 b=WZvh/iiH9SjGRERgQ9TgTbF7/mdNCxo/yvOhzwXYPWuZhEKmaGmbBNEmigv0GI7cYXBtDY00P
 HedcV6+oRuM1ccm0VVwaNZveV4ekBO+r9LqPbnJR2AIVjscn32EMDQPjHI0JlGAHIIaCK3gRS2H
 01ma3c3vjr9mlTg/xsHJiZQ=
Received: from mail.maildlp.com (unknown [172.19.163.127])
 by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jlF8d0VNmzKm4c;
 Thu, 10 Dec 2026 09:13:53 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id D7C2C40561;
 Thu, 10 Dec 2026 09:15:22 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:15:22 +0800
Message-ID: <d6985f0d-6381-48e2-88d1-033798185fd3@huawei.com>
Date: Thu, 10 Dec 2026 09:15:21 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/29] tests/data/acpi: Update PPTT expected tables for
 revision 3
To: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
CC: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-7-ruanjinjie@huawei.com>
 <20261209091411.000043c0@oss.qualcomm.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <20261209091411.000043c0@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.226;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout11.his.huawei.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/10 1:14, Jonathan Cameron 写道:
> On Tue, 8 Dec 2026 11:57:50 +0800
> Jinjie Ruan <ruanjinjie@huawei.com> wrote:
> 
>> Regenerate the expected PPTT tables after the PPTT revision 3 and
>> Cache ID changes.
>>
>> The aarch64 virt PPTT.topology table moves to revision 3 and each
>> cache structure grows by the 4-byte Cache ID field, so the table
>> grows by 24 bytes.  The disassembled diff (abridged):
>>
>>  [000h 0000   4]                    Signature : "PPTT"
>> -[004h 0004   4]                 Table Length : 00000204
>> -[008h 0008   1]                     Revision : 02
>> -[009h 0009   1]                     Checksum : B8
>> +[004h 0004   4]                 Table Length : 0000021C
>> +[008h 0008   1]                     Revision : 03
>> +[009h 0009   1]                     Checksum : 4D
>>
>>  [04Ch 0076   1]                Subtable Type : 01 [Cache Type]
>> -[04Dh 0077   1]                       Length : 18
>> +[04Dh 0077   1]                       Length : 1C
>>  [04Eh 0078   2]                     Reserved : 0000
>> -[050h 0080   4]        Flags (decoded below) : 0000007F
>> +[050h 0080   4]        Flags (decoded below) : 000000FF
>>                                    Size valid : 1
>>                          Number of Sets valid : 1
>>                           Associativity valid : 1
>>                         Allocation Type valid : 1
>>                              Cache Type valid : 1
>>                            Write Policy valid : 1
>>                               Line Size valid : 1
>>  ...
>>  [062h 0098   2]                    Line Size : 0040
>>
>> The other four tables (aarch64 virt PPTT and PPTT.acpihmatvirt,
>> loongarch64 virt PPTT and PPTT.topology) describe no caches, so only
>> the revision field and the resulting checksum change.
> 
> This looks like a dump from an old version of iasl.  We should be seeing

You are absolutely right; indeed, the iasl version is too old and failed
to successfully dump the cache ID.

> 
> Cache ID : XXXXXX at the end from latest acpica-tools version
> 
> A colleague hit this same issue yesterday so I know it's there!
> 
> Other than that I'll assume these are right given the code that generates
> them is fine. So with that in mind
> 
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


