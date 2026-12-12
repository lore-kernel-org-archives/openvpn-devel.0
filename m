Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177D1606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 12 Dec 2026 06:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=VCf6emcx;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=RfJuCj+4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HYXlZ/XG;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=dsKwRfuJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sXjl0ulVbTjhTrgPtqjCQ/ihJRfLJY3XhrMN+ZsQ9w8=; b=VCf6emcxX558FM4dv2aNrfyf1X
	oxxO3QmCYGtu7Qlvh+t06XNXk79JD3gpyZZFDtH12xCHsQxQ9Mr8jk6ckcjm+PrJQ+oZfBWkcmj2J
	lUgrB4+DevjeeNfPIPtJ/recP0kv4XoAY46zS/OQ6AespWLx07AUJ9wIPesFhuF9Yegw=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcGw9-000000004Rh-2fuL;
	Sat, 12 Dec 2026 06:50:29 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcGvw-000000004RQ-0N95
 for openvpn-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 06:50:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Pc14XdmhotuDtXerbRrxk5H3j4tEoo6oK4U5RLWbvNQ=; b=RfJuCj+488HAQvrKFuf+FCbvkV
 EFpDOojTQD3sL5yyZR9tjD3c3P4zil8PNdl1P5uMZM6F3NTE9Dtoti+++wOZw1QdsUXt0tAoqlMht
 MU30NofLQav4qWvD7l7JGSsBS4jOm43JOKU6wtbfMTpBuLbgFfkbqBhEnTMuOmNRDl5s=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Pc14XdmhotuDtXerbRrxk5H3j4tEoo6oK4U5RLWbvNQ=; b=HYXlZ/XGL0bFHQtB3FKYQsif5E
 Y1qyIIU/93Mk1Pzw3XzIoI93u1gTqdKzIPgYOKqs12sU2m+car/B6LIX7EmOo1X6gNzPk5TUAQL0o
 gHXcq4MEzB7KGeCAm8A+7dAEJTYltKkAUR5EgNMJm2ikaSWrrzYSaB1crTHsY7GJ8hdc=;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcGvu-000000000DE-41YI for openvpn-devel@lists.sourceforge.net;
 Sat, 12 Dec 2026 06:50:16 +0000
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so8716095e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 22:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797058208; x=1797663008; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Pc14XdmhotuDtXerbRrxk5H3j4tEoo6oK4U5RLWbvNQ=;
 b=dsKwRfuJmxy0IRuU8pzQcK+TCTaqRoIVtRlC7C4Uif7KfxbgKA7Zi/ELZukohFsoWB
 GhfhCrC2yPAFUeczbFCfGtuocKvyETJTLxV0bmClNGzxYVMU8+91He7JYF7IaOcxHPpt
 UxMRoLsWLk0FXPTPy5MPWQ9VprWXRBWAmQuTxaYJ7zMHnBtc+BV3o1Sr71IyGxKlGwVz
 NoDb/ItjdgeNb0OK5NCLeTsFT6W32LYbNi+eF7h7wjsoQSAvp1tFaoVteOF5Xu0jRUeF
 a920ySaIvSWJkpWW60Y8FDJP3g3qBGNy/g1DBoMHhcjdJqWCDaziZuiQXHZm6F7y+Ny5
 tZ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797058208; x=1797663008;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Pc14XdmhotuDtXerbRrxk5H3j4tEoo6oK4U5RLWbvNQ=;
 b=JPy7DN11jCJRpWSnyxMnnZ2MQQlfkCaXw+afGZ3APm43LFOcutoacsZi6xpOaqFTp0
 QERH8exjf7o338KwKy4oHSwnN6doxleSJx+S5yZjax7Y0c/1Vc4RnE9opHtUlRem1UtN
 QvhsdDlzCcSL6jh4rvFiP5NLmDc8tS4YcwfXcqbt28uSAmVXm3s1MtW5VA+72wehIL97
 YQfR2bp80XtEzOB0T1FYm2pB5NZxez7UQ27qcvKJUPFLO76HypqYsRT5uFVhmg+jkdrK
 rNZWcKtuBsv1wdcrJs1GcFnoOJmONuogG3EbuUdyhpStELhO2phIcaHwOaHQmud6/kZW
 7FkA==
X-Forwarded-Encrypted: i=1;
 AL+hErHYArn6PVIbV14Uq+JEcS4vo1FgygChVerFiF3O0xJVZXXcb2m3QD+NQzS1p5t+2QUGLX4/+7daaGGHyJD8@lists.sourceforge.net
X-Gm-Message-State: APuU4Z8IGcyExhQ01SnphVJNtbcZ/FBWihdM1D5slvYdm4NdbR+1Tt1b
 //tUYKLTHhA2u5JCZ2M2Aigt/iq33dQjJ+AdJ5JpCNaYAI1RckHk7H/JG+w/cIYo6WUOyCYhOQK
 MXVhjBEJKuPKjEUupK/j0TgcdUj0VCvw+YDAtSYt3lXwKYOSfhOKumECqs+1c2Hh+beOHwVd7QO
 /WlgNzzA==
X-Gm-Gg: AZFdTZdx6OC9VuG679Tnm/7ECgZ8n4YHTRLK+fSQyjbX7Fshli2Twa64YKTpzbsQDL/
 4rFNKO095aOvQW8ROYxe1c44n3v6wpF3Lr7PD8bFWLseooUyqUIvMoUL5cPZu/GOfeyTvNQZIsz
 NlJM2dbIvLJg6eNpFLURZ4Pm6rxCmLBHWQY56r3VitxuecNqCYkMQK20uxbQJJ2bhXW8uRWbvHm
 +LItHHva6K4rsUZy+oEBL+d5GOx2ykQ6XhholnVKf67WCf/6EDPbf10/vNZT9F1jBDriOfjcgWp
 1wN2UoWAju7QVOjs6jnBJdWAvuYTQNK3gsVjJL2OXtfompXqpqbI84FU6UC284uTeonALCX2hfq
 hQRTk5yfSL2V6SZUiHqipUvpuJvdrSlhZAex7Ktd6/UKOLx25lXmH1Bj5hZ0Q5T2ZwYhVZxuSwa
 VEWVQLf8lKfowwM4QHwhiXWcaNtbblsvNLSkdBF+mHZpSaZfXi0QEhCQsUNRRdQzoLlRvgYbXlD
 9pf8BwRlshCxqsPK/UN1+HFpMjkUVA5P75fZS4/O4F/h9l8zUqwLGL21qdKEiWhjwIZExMWfLVl
 SZF1CImGmOXCy4lL8qY/E8H6E0ZWoDT9FBKgN673foGE7k/QZKbPKsMsndvqRqX83WFpP+aT+Bd
 z+tBPqcRAHfMUYD8ngHAlw+8skC5/18kNN88ZQY7V7qNSjjvgdLyUAwYFEaL0O5W4zlIC8kZths
 4AUQY/K14d4mXtyTA+4Zdx8v/V/sS3YYCmywXibA==
X-Received: by 2002:a05:600c:8012:b0:4bc:366c:3a34 with SMTP id
 5b1f17b1804b1-4bc3688a284mr3865605e9.14.1797058207456; 
 Fri, 11 Dec 2026 22:50:07 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm69070865e9.3.2026.12.11.22.50.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 22:50:07 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 12 Dec 2026 06:50:03 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe
X-Gerrit-Change-Number: 2421
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2421?usp=email>
X-Gerrit-Commit: 5e4f07d1746f71dcaea862069928f4a9910bab71
X-Gerrit-Comment-Date: Sat, 12 Dec 2026 06:50:03 +0000
In-Reply-To: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
References: <gerrit.1797004363000.I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk3MDA0MzYzMDAwLkk0ZjhkZGEzMWUzZTRjZmQ3Y2E4ODk1ZTA3NzFlNmMzZDBhZjRlN2ZlQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <3b0761d916e8a9b383e11384639e07e389f66888-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcGvu-000000000DE-41YI
Subject: [Openvpn-devel] [S] Change in openvpn[master]: buffer: Switch
 buf_parse param size to size_t
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2863681668391531584=="
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2863681668391531584==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="gA7u4AVTgsw="; charset=UTF-8

--gA7u4AVTgsw=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld=2E

R=
=C4=83zvan Cojocaru has posted comments on this change by Frank Lichtenheld=
=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=3Demail )

Change=
 subject: buffer: Switch buf_parse param size to size_t
=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 2: Code-Review+2


-=
- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=3Dema=
il
To unsubscribe, or for help writing mail filters, visit https://gerrit=
=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-P=
roject: openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I4f8dda31e3e4cfd7ca=
8895e0771e6c3d0af4e7fe
Gerrit-Change-Number: 2421
Gerrit-PatchSet: 2
Gerrit=
-Owner: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne S=
chwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <=
razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esour=
ceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
=
Gerrit-Attention: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Commen=
t-Date: Sat, 12 Dec 2026 06:50:03 +0000
Gerrit-HasComments: No
Gerrit-Has-L=
abels: Yes

--gA7u4AVTgsw=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld=2E </p>
<p>R=C4=83zva=
n Cojocaru has posted comments on this change by Frank Lichtenheld=2E</p><p=
>Patch set 2:<span style=3D"border-radius: 3px; display: inline-block; marg=
in: 0 2px; padding: 4px;background-color: #d4ffd4;">Code-Review +2</span></=
p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=3Demail=
">View Change</a></p><ul style=3D"list-style: none; padding: 0;"></ul><p>To=
 view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2421?usp=
=3Demail">change 2421</a>=2E To unsubscribe, or for help writing mail filte=
rs, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">s=
ettings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessa=
ge"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/View=
Action"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/ope=
nvpn/+/2421?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/>=
</div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment </di=
v>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=
=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"=
> Gerrit-Change-Id: I4f8dda31e3e4cfd7ca8895e0771e6c3d0af4e7fe </div>
<div s=
tyle=3D"display:none"> Gerrit-Change-Number: 2421 </div>
<div style=3D"disp=
lay:none"> Gerrit-PatchSet: 2 </div>
<div style=3D"display:none"> Gerrit-Ow=
ner: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D=
"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eor=
g&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: R=C4=83zvan Cojo=
caru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-CC: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>=

<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openv=
pn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: =
Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"disp=
lay:none"> Gerrit-Comment-Date: Sat, 12 Dec 2026 06:50:03 +0000 </div>
<div=
 style=3D"display:none"> Gerrit-HasComments: No </div>
<div style=3D"displa=
y:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--gA7u4AVTgsw=--


--===============2863681668391531584==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2863681668391531584==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2863681668391531584==--

